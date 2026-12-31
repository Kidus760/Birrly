import 'dart:math' as math;
import '../entities/category.dart';
import '../entities/dates.dart';
import '../entities/ethiopian_date.dart';
import '../entities/models.dart';

bool isIncome(Transaction t) => t.type == 'income';
bool isSpend(Transaction t) => t.type == 'expense' || t.type == 'transfer_out';
double spendAmt(Transaction t) => t.amount + t.fee;

List<Account> visibleAccounts(FinanceState s) =>
    s.accounts.where((a) => !a.isHidden).toList();

double totalBalanceOf(FinanceState s) =>
    visibleAccounts(s).fold(0.0, (acc, a) => acc + a.balance);

int _parseMs(String iso) {
  try {
    return DateTime.parse(iso).millisecondsSinceEpoch;
  } catch (_) {
    return 0;
  }
}

int _byDateDesc(Transaction a, Transaction b) {
  final d = _parseMs(b.date).compareTo(_parseMs(a.date));
  if (d != 0) return d;
  return b.id.compareTo(a.id);
}

List<Transaction> visibleTransactions(FinanceState s) {
  final hidden = s.accounts.where((a) => a.isHidden).map((a) => a.id).toSet();
  final byId = {for (final t in s.transactions) t.id: t};
  return s.transactions.where((t) {
    if (hidden.contains(t.accountId)) return false;
    if (t.merged == true) {
      final partner = t.pairedWith != null ? byId[t.pairedWith] : null;
      if (partner != null && !hidden.contains(partner.accountId)) {
        return false;
      }
    }
    return true;
  }).toList()
    ..sort(_byDateDesc);
}

class RefundIndex {
  RefundIndex({
    required this.totals,
    required this.linked,
    required this.excess,
    required this.byId,
  });
  final Map<String, double> totals; // target payment id -> total refunded
  final Set<String> linked; // incoming transaction ids that are refunds
  final Map<String, double> excess; // refund tx id -> excess above target spend
  final Map<String, Transaction> byId;
}

RefundIndex refundIndex(List<Transaction> txs) {
  final byId = {for (final t in txs) t.id: t};
  final totals = <String, double>{};
  final linked = <String>{};
  final excess = <String, double>{};
  final remainingByTarget = <String, double>{};

  final refunds = <Transaction>[];
  for (final t in txs) {
    if (t.excluded == true || t.type != 'income') continue;
    final targetIds = t.effectiveRefundTargets;
    if (targetIds.isEmpty) continue;
    final hasValidTarget = targetIds.any((id) {
      final target = byId[id];
      return target != null && target.excluded != true && isSpend(target);
    });
    if (hasValidTarget) {
      refunds.add(t);
    }
  }

  refunds.sort((a, b) {
    final d = _parseMs(a.date).compareTo(_parseMs(b.date));
    return d != 0 ? d : a.id.compareTo(b.id);
  });

  for (final r in refunds) {
    final targets = <Transaction>[];
    for (final id in r.effectiveRefundTargets) {
      final target = byId[id];
      if (target != null && target.excluded != true && isSpend(target)) {
        targets.add(target);
      }
    }
    if (targets.isEmpty) continue;
    targets.sort((a, b) {
      final d = _parseMs(a.date).compareTo(_parseMs(b.date));
      return d != 0 ? d : a.id.compareTo(b.id);
    });

    linked.add(r.id);
    var left = r.amount;
    for (final target in targets) {
      if (left <= 0.0001) break;
      final remaining = remainingByTarget.putIfAbsent(target.id, () => spendAmt(target));
      if (remaining <= 0.0001) continue;
      final absorbed = math.min(remaining, left);
      remainingByTarget[target.id] = math.max(0.0, remaining - absorbed);
      totals[target.id] = (totals[target.id] ?? 0.0) + absorbed;
      left -= absorbed;
    }
    if (left > 0.0001) {
      excess[r.id] = left;
    }
  }

  return RefundIndex(totals: totals, linked: linked, excess: excess, byId: byId);
}

Map<String, double> refundTotals(List<Transaction> txs) => refundIndex(txs).totals;

double netSpend(Transaction t, Map<String, double> totals) =>
    math.max(0.0, spendAmt(t) - (totals[t.id] ?? 0.0));

class RangeStats {
  RangeStats({
    required this.income,
    required this.expense,
    required this.net,
    required this.txCount,
    required this.categoryTotals,
  });

  final double income;
  final double expense;
  final double net;
  final int txCount;
  final Map<String, double> categoryTotals;
}

RangeStats sumRange(List<Transaction> txs, DateTime from, DateTime to) {
  final f = from.millisecondsSinceEpoch;
  final e = to.millisecondsSinceEpoch;
  final refIdx = refundIndex(txs);
  final totals = refIdx.totals;
  final linked = refIdx.linked;

  var income = 0.0;
  var expense = 0.0;
  var txCount = 0;
  final categoryTotals = <String, double>{};

  for (final t in txs) {
    if (t.excluded == true) continue;
    final ms = _parseMs(t.date);
    if (ms < f || ms >= e) continue;
    txCount++;

    if (isIncome(t)) {
      if (!linked.contains(t.id)) {
        income += t.amount;
      } else {
        income += refIdx.excess[t.id] ?? 0.0;
      }
    } else if (isSpend(t)) {
      final a = netSpend(t, totals);
      expense += a;
      categoryTotals[t.category] = (categoryTotals[t.category] ?? 0.0) + a;
    } else if (t.type == 'transfer_own' && t.fee > 0) {
      expense += t.fee;
      categoryTotals['transfer'] = (categoryTotals['transfer'] ?? 0.0) + t.fee;
    }
  }

  return RangeStats(
    income: income,
    expense: expense,
    net: income - expense,
    txCount: txCount,
    categoryTotals: categoryTotals,
  );
}

Map<String, double> spendByCategory(List<Transaction> txs, DateTime from, DateTime to) {
  final s = sumRange(txs, from, to);
  return s.categoryTotals;
}

class PeriodRangeResult {
  PeriodRangeResult(this.from, this.to);
  final DateTime from;
  final DateTime to;
}

PeriodRangeResult periodRange(String period, DateTime now, [int offset = 0, bool ethiopian = false]) {
  if (period == 'monthly') {
    if (ethiopian) {
      final etNow = EtDate.fromGregorian(now);
      final fromEt = EtDate(etNow.year, etNow.month, 1).addMonths(offset);
      final toEt = fromEt.addMonths(1);
      return PeriodRangeResult(fromEt.toGregorian(), toEt.toGregorian());
    }
    final from = addMonths(startOfMonth(now), offset);
    return PeriodRangeResult(from, addMonths(from, 1));
  }
  final from = addDays(startOfWeek(now), offset * 7);
  return PeriodRangeResult(from, addDays(from, 7));
}

class BudgetUtil {
  BudgetUtil({
    required this.budget,
    required this.spent,
    required this.limit,
    required this.pct,
    required this.status,
    required this.label,
    required this.color,
  });

  final Budget budget;
  final double spent;
  final double limit;
  final double pct;
  final String status; // 'ok' | 'warning' | 'over'
  final String label;
  final String color; // 'success' | 'warning' | 'danger'
}

List<BudgetUtil> budgetUtilization(
  List<Budget> budgets,
  List<Transaction> txs,
  DateTime now, {
  bool ethiopian = false,
}) {
  return budgets.map((b) {
    final pr = periodRange(b.period, now, 0, ethiopian);
    final spent = spendByCategory(txs, pr.from, pr.to)[b.category] ?? 0.0;
    final limit = b.amount + (b.rollover ? b.rolloverBalance : 0.0);
    final pct = limit > 0 ? (spent / limit) * 100 : (spent > 0 ? 100.0 : 0.0);
    final status = pct >= 100 ? 'over' : (pct >= 80 ? 'warning' : 'ok');
    final ci = categoryMeta(b.category);
    final color = status == 'over' ? 'danger' : (status == 'warning' ? 'warning' : 'success');
    return BudgetUtil(
      budget: b,
      spent: spent,
      limit: limit,
      pct: pct,
      status: status,
      label: ci.label,
      color: color,
    );
  }).toList();
}

double txFees(Transaction t) =>
    t.fee +
    (isSpend(t) && RegExp(r'service fee|charge', caseSensitive: false).hasMatch(t.description)
        ? t.amount
        : 0.0);

class FeesResult {
  FeesResult(this.total, this.count);
  final double total;
  final int count;
}

FeesResult feesIn(List<Transaction> txs, DateTime from, DateTime to) {
  final f = from.millisecondsSinceEpoch;
  final e = to.millisecondsSinceEpoch;
  var total = 0.0;
  var count = 0;
  for (final t in txs) {
    if (t.excluded == true) continue;
    final ms = _parseMs(t.date);
    if (ms < f || ms >= e) continue;
    final x = txFees(t);
    if (x > 0) {
      total += x;
      count++;
    }
  }
  return FeesResult(total, count);
}

DateTime equbDueDate(Equb e, int cycle) {
  final parts = e.startDate.split('T')[0].split('-');
  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final day = int.parse(parts[2]);
  final s = DateTime(year, month, day);

  if (e.frequency == 'monthly') {
    return DateTime(s.year, s.month + cycle, s.day);
  }
  return addDays(s, cycle * (e.frequency == 'weekly' ? 7 : 14));
}

class NextEqubRound {
  NextEqubRound(this.cycle, this.due);
  final int cycle;
  final DateTime due;
}

class EqubStatusResult {
  EqubStatusResult({
    required this.overdue,
    required this.next,
    required this.paidCount,
    required this.remaining,
    required this.contributed,
    required this.pot,
    required this.payoutDue,
    required this.finished,
    required this.daysToNext,
  });

  final int overdue;
  final NextEqubRound? next;
  final int paidCount;
  final int remaining;
  final double contributed;
  final double pot;
  final DateTime? payoutDue;
  final bool finished;
  final int? daysToNext;
}

EqubStatusResult equbStatus(Equb e, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final paid = e.paidCycles.toSet();
  var overdue = 0;
  NextEqubRound? next;

  for (var c = 0; c < e.members; c++) {
    if (paid.contains(c)) continue;
    final due = equbDueDate(e, c);
    if (due.millisecondsSinceEpoch < today.millisecondsSinceEpoch) {
      overdue++;
    }
    next ??= NextEqubRound(c, due);
  }

  return EqubStatusResult(
    overdue: overdue,
    next: next,
    paidCount: paid.length,
    remaining: math.max(0, e.members - paid.length),
    contributed: paid.length * e.amount,
    pot: e.members * e.amount,
    payoutDue: e.payoutCycle != null ? equbDueDate(e, e.payoutCycle!) : null,
    finished: paid.length >= e.members,
    daysToNext: next != null
        ? ((next.due.millisecondsSinceEpoch - today.millisecondsSinceEpoch) / (24 * 3600 * 1000)).ceil()
        : null,
  );
}

double equbPaidIn(List<Equb> equbs, DateTime from, DateTime to) {
  final f = from.millisecondsSinceEpoch;
  final e2 = to.millisecondsSinceEpoch;
  var sum = 0.0;
  for (final e in equbs) {
    for (final c in e.paidCycles) {
      final at = e.paidAt?[c.toString()];
      final ms = at != null ? _parseMs(at) : equbDueDate(e, c).millisecondsSinceEpoch;
      if (ms >= f && ms < e2) {
        sum += e.amount;
      }
    }
  }
  return sum;
}

class EqubDueItem {
  EqubDueItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.due,
    required this.overdue,
  });

  final String id;
  final String name;
  final double amount;
  final DateTime due;
  final bool overdue;
}

List<EqubDueItem> equbDueList(List<Equb> equbs, DateTime until, DateTime today) {
  final items = <EqubDueItem>[];
  for (final e in equbs) {
    var overdueTaken = 0;
    for (var c = 0; c < e.members; c++) {
      if (e.paidCycles.contains(c)) continue;
      final due = equbDueDate(e, c);
      if (!(due.millisecondsSinceEpoch < until.millisecondsSinceEpoch)) break;
      final overdue = due.millisecondsSinceEpoch < today.millisecondsSinceEpoch;
      if (overdue && overdueTaken >= 1) continue;
      if (overdue) overdueTaken++;
      items.add(EqubDueItem(
        id: '${e.id}_$c',
        name: e.name,
        amount: e.amount,
        due: due,
        overdue: overdue,
      ));
    }
  }
  items.sort((x, y) => x.due.millisecondsSinceEpoch.compareTo(y.due.millisecondsSinceEpoch));
  return items.take(30).toList();
}

double equbReserve(List<Equb> equbs, DateTime until, DateTime today) =>
    equbDueList(equbs, until, today).fold(0.0, (acc, i) => acc + i.amount);

DateTime cycleEnd(DateTime at, String freq) {
  if (freq == 'weekly') return addDays(at, 7);
  final nextMonth = at.month + 1;
  final year = at.year + (nextMonth > 12 ? 1 : 0);
  final m = nextMonth > 12 ? 1 : nextMonth;
  final daysInNext = DateTime(year, m + 1, 0).day;
  return DateTime(
    year,
    m,
    math.min(at.day, daysInNext),
    at.hour,
    at.minute,
  );
}

class CurrentFrameResult {
  CurrentFrameResult({
    required this.from,
    required this.to,
    required this.source,
    this.last,
    required this.freq,
  });

  final DateTime from;
  final DateTime to;
  final String source; // 'cycle' | 'calendar'
  final IncomeEvent? last;
  final String freq;
}

CurrentFrameResult currentFrame(FinanceState s, DateTime now) {
  final freq = s.incomeFreq;
  IncomeEvent? last;
  for (final e in s.incomeEvents) {
    if (last == null || e.at.compareTo(last.at) > 0) {
      last = e;
    }
  }
  if (last != null) {
    final from = DateTime.parse(last.at).toLocal();
    final nominalEnd = cycleEnd(from, last.freq);
    if (now.millisecondsSinceEpoch >= from.millisecondsSinceEpoch) {
      final today = DateTime(now.year, now.month, now.day);
      final to = now.millisecondsSinceEpoch < nominalEnd.millisecondsSinceEpoch
          ? nominalEnd
          : addDays(today, 1);
      return CurrentFrameResult(from: from, to: to, source: 'cycle', last: last, freq: freq);
    }
  }
  final r = periodRange(freq == 'weekly' ? 'weekly' : 'monthly', now, 0);
  return CurrentFrameResult(from: r.from, to: r.to, source: 'calendar', last: last, freq: freq);
}

double freeMoney(FinanceState s, DateTime until, DateTime today) {
  final goals = s.goals
      .where((g) => !g.withdrawn)
      .fold(0.0, (acc, g) => acc + g.allocatedAmount);
  return totalBalanceOf(s) - goals - equbReserve(s.equbs, until, today);
}

double _clamp(double x, double lo, double hi) => math.min(hi, math.max(lo, x));

class PanelInfo {
  PanelInfo({
    required this.start,
    required this.max,
    required this.used,
    required this.extra,
    required this.usedPct,
    required this.day,
    required this.totalDays,
  });

  final double start;
  final double max;
  final double used;
  final double extra;
  final double usedPct;
  final int day;
  final int totalDays;
}

class SafeToSpendResult {
  SafeToSpendResult({
    required this.free,
    required this.perDay,
    required this.daysLeft,
    required this.reserve,
    required this.frame,
    this.panel,
    required this.incomeDue,
    required this.freq,
  });

  final double free;
  final double perDay;
  final int daysLeft;
  final double reserve;
  final CurrentFrameResult frame;
  final PanelInfo? panel;
  final bool incomeDue;
  final String freq;
}

SafeToSpendResult safeToSpend(
  FinanceState s,
  DateTime now, {
  String? period,
  bool ethiopian = false,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final effectivePeriod = (period == 'monthly' || period == 'weekly')
      ? period!
      : (s.incomeFreq == 'monthly' ? 'monthly' : 'weekly');
  final pr = periodRange(effectivePeriod, now, 0, ethiopian);
  final frame = CurrentFrameResult(
    from: pr.from,
    to: pr.to,
    source: 'calendar',
    last: currentFrame(s, now).last,
    freq: effectivePeriod,
  );
  final reserve = equbReserve(s.equbs, frame.to, today);
  final free = freeMoney(s, frame.to, today);

  final visTxs = visibleTransactions(s);
  final stats = sumRange(visTxs, pr.from, pr.to);
  final used = stats.expense;
  final extra = stats.income;
  final max = free + used;
  final start = max - extra;

  final totalDays = math.max(
    1,
    ((pr.to.millisecondsSinceEpoch - pr.from.millisecondsSinceEpoch) / (24 * 3600 * 1000)).round(),
  );
  final rawDay = ((today.millisecondsSinceEpoch - pr.from.millisecondsSinceEpoch) / (24 * 3600 * 1000)).floor() + 1;
  final day = rawDay.clamp(1, totalDays);
  final daysLeft = math.max(1, totalDays - day + 1);
  final usedPct = max > 0 ? _clamp((used / max) * 100, 0, 100) : (used > 0 ? 100.0 : 0.0);

  final panel = PanelInfo(
    start: start,
    max: max,
    used: used,
    extra: extra,
    usedPct: usedPct,
    day: day,
    totalDays: totalDays,
  );

  return SafeToSpendResult(
    free: free,
    perDay: math.max(0.0, free) / daysLeft,
    daysLeft: daysLeft,
    reserve: reserve,
    frame: frame,
    panel: panel,
    incomeDue: false,
    freq: effectivePeriod,
  );
}

FinanceState applyRollover(FinanceState s, DateTime now) {
  final txs = visibleTransactions(s);
  var changed = false;
  final budgets = s.budgets.map((b) {
    if (!b.rollover) return b;
    final key = periodKey(b.period, now);
    if (b.lastProcessedPeriod == key) return b;
    changed = true;
    if (b.lastProcessedPeriod == null) {
      return b.copyWith(lastProcessedPeriod: key);
    }
    final pr = periodRange(b.period, now, -1);
    final prevSpent = spendByCategory(txs, pr.from, pr.to)[b.category] ?? 0.0;
    final unused = math.max(0.0, b.amount + b.rolloverBalance - prevSpent);
    return b.copyWith(rolloverBalance: unused, lastProcessedPeriod: key);
  }).toList();

  return changed ? s.copyWith(budgets: budgets) : s;
}

class GoalDeadlineInfo {
  GoalDeadlineInfo({
    required this.deadline,
    required this.weeksLeft,
    required this.remaining,
    this.weeklyNeeded,
    required this.overdue,
  });

  final DateTime deadline;
  final int weeksLeft;
  final double remaining;
  final double? weeklyNeeded;
  final bool overdue;
}

GoalDeadlineInfo? goalDeadlineInfo(Goal g, [DateTime? now]) {
  if (g.deadline == null || g.deadline!.isEmpty) return null;
  final d = now ?? DateTime.now();
  final dlParts = g.deadline!.split('T')[0].split('-');
  if (dlParts.length < 3) return null;
  final deadline = DateTime(int.parse(dlParts[0]), int.parse(dlParts[1]), int.parse(dlParts[2]), 23, 59, 59);
  final diff = deadline.millisecondsSinceEpoch - d.millisecondsSinceEpoch;
  final overdue = diff < 0;
  final dayMs = 24 * 3600 * 1000;
  final weeksLeft = overdue
      ? -((-diff / (7 * dayMs)).ceil())
      : math.max(1, (diff / (7 * dayMs)).ceil());
  final remaining = math.max(0.0, g.targetAmount - g.allocatedAmount);
  return GoalDeadlineInfo(
    deadline: deadline,
    weeksLeft: weeksLeft,
    remaining: remaining,
    weeklyNeeded: overdue ? null : (remaining / weeksLeft),
    overdue: overdue,
  );
}
