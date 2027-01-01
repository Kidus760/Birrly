import '../entities/models.dart';

const int kOwnWindowMs = 15 * 60 * 1000;
const int kCashWindowMs = 24 * 60 * 60 * 1000;
const int kDupWindowMs = 10 * 60 * 1000;

int _parseMs(String iso) {
  try {
    return DateTime.parse(iso).millisecondsSinceEpoch;
  } catch (_) {
    return 0;
  }
}

int _byDate(Transaction a, Transaction b) {
  final d = _parseMs(a.date).compareTo(_parseMs(b.date));
  if (d != 0) return d;
  return a.id.compareTo(b.id);
}

bool _isSpend(Transaction t) => t.type == 'expense' || t.type == 'transfer_out';

String _accName(List<Account> accounts, String id) {
  for (final a in accounts) {
    if (a.id == id) return a.name;
  }
  return id;
}

String _inferType(Transaction t) =>
    RegExp(r'^(from own|cash from bank)', caseSensitive: false).hasMatch(t.description)
        ? 'income'
        : 'expense';

String pairLabel(Transaction t, Transaction p, List<Account> accounts) {
  final incoming = (t.orig?.type ?? t.type) == 'income';
  if (p.accountId == 'cash' || t.accountId == 'cash') {
    return incoming ? 'Cash deposit' : 'Cash withdrawal';
  }
  final name = _accName(accounts, p.accountId);
  return incoming ? 'Own transfer from $name' : 'Own transfer to $name';
}

Map<String, String> findPairs(List<Transaction> outs, List<Transaction> ins, int windowMs) {
  final byAmt = <String, List<Transaction>>{};
  for (final t in ins) {
    final k = t.amount.toStringAsFixed(2);
    (byAmt[k] ??= []).add(t);
  }
  final used = <String>{};
  final pairs = <String, String>{};
  for (final o in outs) {
    final cands = byAmt[o.amount.toStringAsFixed(2)];
    if (cands == null) continue;
    final ot = _parseMs(o.date);
    Transaction? best;
    var bestDiff = windowMs + 1;
    for (final c in cands) {
      if (used.contains(c.id) || c.accountId == o.accountId) continue;
      final d = (_parseMs(c.date) - ot).abs();
      if (d < bestDiff) {
        bestDiff = d;
        best = c;
      }
    }
    if (best != null && bestDiff <= windowMs) {
      used.add(best.id);
      pairs[o.id] = best.id;
      pairs[best.id] = o.id;
    }
  }
  return pairs;
}

List<Transaction> pairTransactions(
  List<Transaction> txs,
  Map<String, String> pairs,
  List<Account> accounts,
) {
  final byId = {for (final t in txs) t.id: t};
  return txs.map((t) {
    final pid = pairs[t.id];
    final p = pid != null ? byId[pid] : null;
    if (pid == null || p == null) return t;

    if (t.type == 'transfer_own') {
      final isFromOwn = RegExp(r'^from own', caseSensitive: false).hasMatch(t.description);
      return t.copyWith(
        pairedWith: pid,
        clearNoPair: true,
        merged: t.accountId != 'cash' && isFromOwn ? true : t.merged,
      );
    }

    final incoming = t.type == 'income';
    return t.copyWith(
      orig: OrigTx(type: t.type, category: t.category, description: t.description),
      type: 'transfer_own',
      category: 'transfer_own',
      description: t.accountId == 'cash' ? t.description : pairLabel(t, p, accounts),
      pairedWith: pid,
      clearNoPair: true,
      merged: incoming && t.accountId != 'cash' ? true : null,
      clearMerged: !(incoming && t.accountId != 'cash'),
    );
  }).toList();
}

Transaction revertTx(Transaction t, [String? cat]) {
  final type = t.orig?.type ?? _inferType(t);
  final category = cat ?? t.orig?.category ?? (type == 'income' ? 'income' : 'transfer');
  return t.copyWith(
    type: type,
    category: category,
    description: t.orig?.description ?? t.description,
    clearOrig: true,
    clearPairedWith: true,
    clearMerged: true,
    noPair: true,
  );
}

FinanceState matchOwnTransfers(FinanceState s) {
  bool ok(Transaction t) => t.pairedWith == null && t.noPair != true;
  var txs = s.transactions;

  // Only pair explicit self-transfer entries:
  // 1) Manual Cash "From bank" entries paired with matching bank debit within 24h
  final cashIns = txs.where((t) => t.accountId == 'cash' && t.type == 'transfer_own' && t.pairedWith == null && t.noPair != true).toList();
  final outs2 = txs.where((t) => _isSpend(t) && ok(t) && t.accountId != 'cash').toList()..sort(_byDate);
  final p2 = findPairs(outs2, cashIns, kCashWindowMs);
  if (p2.isNotEmpty) txs = pairTransactions(txs, p2, s.accounts);

  // 2) Explicit native same-bank "To own" / "From own" SMS alerts within 15m
  bool native(Transaction t) => t.type == 'transfer_own' && t.accountId != 'cash' && t.pairedWith == null && t.noPair != true;
  final outs3 = txs.where((t) => native(t) && RegExp(r'^to own', caseSensitive: false).hasMatch(t.description)).toList()..sort(_byDate);
  final ins3 = txs.where((t) => native(t) && RegExp(r'^from own', caseSensitive: false).hasMatch(t.description)).toList();
  final p3 = findPairs(outs3, ins3, kOwnWindowMs);
  if (p3.isNotEmpty) txs = pairTransactions(txs, p3, s.accounts);

  return s.copyWith(transactions: txs);
}

FinanceState convertToOwnTransfer(FinanceState s, String id) {
  Transaction? tx;
  for (final t in s.transactions) {
    if (t.id == id) {
      tx = t;
      break;
    }
  }
  if (tx == null || tx.type == 'transfer_own') return s;
  final ot = _parseMs(tx.date);
  Transaction? best;
  var bd = kCashWindowMs + 1;
  for (final c in s.transactions) {
    if (c.id == tx.id || c.accountId == tx.accountId || c.pairedWith != null) continue;
    final opposite = _isSpend(tx) ? c.type == 'income' : _isSpend(c);
    if (!opposite || c.amount.toStringAsFixed(2) != tx.amount.toStringAsFixed(2)) continue;
    final d = (_parseMs(c.date) - ot).abs();
    if (d < bd) {
      bd = d;
      best = c;
    }
  }
  if (best != null && bd <= kCashWindowMs) {
    final pairs = {tx.id: best.id, best.id: tx.id};
    return s.copyWith(transactions: pairTransactions(s.transactions, pairs, s.accounts));
  }
  return s.copyWith(
    transactions: s.transactions.map((t) {
      if (t.id == id) {
        return t.copyWith(
          orig: OrigTx(type: t.type, category: t.category, description: t.description),
          type: 'transfer_own',
          category: 'transfer_own',
          clearNoPair: true,
        );
      }
      return t;
    }).toList(),
  );
}

FinanceState setTxCategory(FinanceState s, String id, String category) {
  Transaction? tx;
  for (final t in s.transactions) {
    if (t.id == id) {
      tx = t;
      break;
    }
  }
  if (tx == null) return s;

  FinanceState setOnly() => s.copyWith(
        transactions: s.transactions.map((t) => t.id == id ? t.copyWith(category: category) : t).toList(),
      );

  if (category == 'transfer_own') {
    return tx.type == 'transfer_own' ? setOnly() : convertToOwnTransfer(s, id);
  }
  if (tx.type != 'transfer_own') return setOnly();

  final partner = tx.pairedWith;
  return s.copyWith(
    transactions: s.transactions.map((t) {
      if (t.id == id) return revertTx(t, category);
      if (partner != null && t.id == partner) return revertTx(t);
      return t;
    }).toList(),
  );
}

FinanceState cleanupState(FinanceState s) {
  var txs = s.transactions.map((t) {
    if (t.type == 'income' && t.category == 'transfer') {
      return t.copyWith(category: 'income');
    } else if (_isSpend(t) && t.category == 'income') {
      return t.copyWith(category: 'transfer');
    }
    return t;
  }).toList();

  final keptBy = <String, List<Transaction>>{};
  final drop = <String>{};
  final sorted = [...txs]..sort((a, b) {
      final d = _byDate(a, b);
      if (d != 0) return d;
      final aPaired = a.pairedWith != null ? 0 : 1;
      final bPaired = b.pairedWith != null ? 0 : 1;
      return aPaired.compareTo(bPaired);
    });

  for (final t in sorted) {
    if (t.accountId == 'cash') continue;
    final key = '${t.accountId}|${t.amount.toStringAsFixed(2)}|${t.orig?.type ?? t.type}';
    final arr = keptBy[key] ??= [];
    final ms = _parseMs(t.date);
    final dup = arr.any((k) =>
        (t.txRef != null && k.txRef != null && t.txRef == k.txRef) ||
        ((_parseMs(k.date) - ms).abs() <= kDupWindowMs && (k.balanceAfter - t.balanceAfter).abs() < 0.005));
    if (dup) {
      drop.add(t.id);
    } else {
      arr.add(t);
    }
  }

  if (drop.isNotEmpty) {
    txs = txs.where((t) => !drop.contains(t.id)).toList();
  }

  final ids = {for (final t in txs) t.id};
  final byId = {for (final t in txs) t.id: t};
  txs = txs.map((t) {
    if (t.pairedWith == null) return t;
    final p = byId[t.pairedWith];
    if (p == null || !ids.contains(t.pairedWith)) {
      return revertTx(t).copyWith(clearNoPair: true);
    }
    if (t.type == 'transfer_own' && t.orig != null && t.accountId != 'cash') {
      final wantMerged = t.orig!.type == 'income';
      final labelled = RegExp(r'^(Own transfer|Cash withdrawal|Cash deposit)').hasMatch(t.description);
      if ((t.merged == true) == wantMerged && labelled) return t;
      return t.copyWith(
        merged: wantMerged ? true : null,
        clearMerged: !wantMerged,
        orig: OrigTx(
          type: t.orig!.type,
          category: t.orig!.category,
          description: t.orig!.description ?? t.description,
        ),
        description: labelled ? t.description : pairLabel(t, p, s.accounts),
      );
    }
    return t;
  }).toList();

  final byId2 = {for (final t in txs) t.id: t};
  final goalIds = {for (final g in s.goals) g.id};
  txs = txs.map((t) {
    var next = t;
    final rawRefundIds = next.effectiveRefundTargets;
    if (rawRefundIds.isNotEmpty) {
      final validIds = next.type == 'income'
          ? rawRefundIds.where((id) {
              final target = byId2[id];
              return target != null && _isSpend(target) && target.id != next.id;
            }).toList()
          : <String>[];
      if (validIds.isEmpty) {
        next = next.copyWith(clearRefundOf: true, clearRefundTargets: true);
      } else if (validIds.length == 1) {
        next = next.copyWith(refundOf: validIds.first, clearRefundTargets: true);
      } else {
        next = next.copyWith(refundOf: validIds.first, refundTargets: validIds);
      }
    }
    if (next.goalId != null && (!goalIds.contains(next.goalId) || !_isSpend(next))) {
      next = next.copyWith(clearGoalId: true);
    }
    return next;
  }).toList();

  return s.copyWith(transactions: txs);
}
