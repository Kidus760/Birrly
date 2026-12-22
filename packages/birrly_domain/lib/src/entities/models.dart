import 'category.dart';

bool _listEq<T>(List<T>? a, List<T>? b) {
  if (identical(a, b)) return true;
  if (a == null || b == null || a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

bool _mapEq<K, V>(Map<K, V>? a, Map<K, V>? b) {
  if (identical(a, b)) return true;
  if (a == null || b == null || a.length != b.length) return false;
  for (final k in a.keys) {
    if (!b.containsKey(k) || b[k] != a[k]) return false;
  }
  return true;
}

class OrigTx {
  final String type;
  final String category;
  final String? description;

  const OrigTx({
    required this.type,
    required this.category,
    this.description,
  });

  Map<String, dynamic> toJson() => {
    'type': type,
    'category': category,
    if (description != null) 'description': description,
  };

  factory OrigTx.fromJson(Map<String, dynamic> j) => OrigTx(
    type: j['type'] as String,
    category: j['category'] as String,
    description: j['description'] as String?,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrigTx &&
          other.type == type &&
          other.category == category &&
          other.description == description);

  @override
  int get hashCode => Object.hash(type, category, description);
}

class Transaction {
  final String id;
  final String accountId;
  final String type; // income, expense, transfer_out, transfer_own
  final double amount;
  final double fee;
  final String? counterparty;
  final String description;
  final String category;
  final String date;
  final double balanceAfter;
  final String? txRef;
  final String smsId;
  final String? note;
  final String? pairedWith;
  final OrigTx? orig;
  final bool? noPair;
  final String? refundOf;
  final List<String>? refundTargets;
  final String? goalId;
  final bool? merged;
  final bool? excluded;

  const Transaction({
    required this.id,
    required this.accountId,
    required this.type,
    required this.amount,
    required this.fee,
    this.counterparty,
    required this.description,
    required this.category,
    required this.date,
    required this.balanceAfter,
    this.txRef,
    required this.smsId,
    this.note,
    this.pairedWith,
    this.orig,
    this.noPair,
    this.refundOf,
    this.refundTargets,
    this.goalId,
    this.merged,
    this.excluded,
  });

  CategoryMeta get categoryMetaInfo => categoryMeta(category);

  List<String> get effectiveRefundTargets {
    final ids = <String>[];
    if (refundTargets != null) {
      for (final id in refundTargets!) {
        if (id.isNotEmpty && !ids.contains(id)) ids.add(id);
      }
    }
    if (refundOf != null && refundOf!.isNotEmpty && !ids.contains(refundOf)) {
      ids.add(refundOf!);
    }
    return ids;
  }

  Transaction copyWith({
    String? id,
    String? accountId,
    String? type,
    double? amount,
    double? fee,
    String? counterparty,
    String? description,
    String? category,
    String? date,
    double? balanceAfter,
    String? txRef,
    String? smsId,
    String? note,
    String? pairedWith,
    OrigTx? orig,
    bool? noPair,
    String? refundOf,
    List<String>? refundTargets,
    String? goalId,
    bool? merged,
    bool? excluded,
    bool clearPairedWith = false,
    bool clearOrig = false,
    bool clearMerged = false,
    bool clearNoPair = false,
    bool clearRefundOf = false,
    bool clearRefundTargets = false,
    bool clearGoalId = false,
    bool clearNote = false,
    bool clearExcluded = false,
  }) {
    return Transaction(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      fee: fee ?? this.fee,
      counterparty: counterparty ?? this.counterparty,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      txRef: txRef ?? this.txRef,
      smsId: smsId ?? this.smsId,
      note: clearNote ? null : (note ?? this.note),
      pairedWith: clearPairedWith ? null : (pairedWith ?? this.pairedWith),
      orig: clearOrig ? null : (orig ?? this.orig),
      noPair: clearNoPair ? null : (noPair ?? this.noPair),
      refundOf: clearRefundOf ? null : (refundOf ?? this.refundOf),
      refundTargets: clearRefundTargets ? null : (refundTargets ?? this.refundTargets),
      goalId: clearGoalId ? null : (goalId ?? this.goalId),
      merged: clearMerged ? null : (merged ?? this.merged),
      excluded: clearExcluded ? null : (excluded ?? this.excluded),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'accountId': accountId,
    'type': type,
    'amount': amount,
    'fee': fee,
    if (counterparty != null) 'counterparty': counterparty,
    'description': description,
    'category': category,
    'date': date,
    'balanceAfter': balanceAfter,
    if (txRef != null) 'txRef': txRef,
    'smsId': smsId,
    if (note != null) 'note': note,
    if (pairedWith != null) 'pairedWith': pairedWith,
    if (orig != null) 'orig': orig!.toJson(),
    if (noPair != null) 'noPair': noPair,
    if (refundOf != null) 'refundOf': refundOf,
    if (refundTargets != null && refundTargets!.isNotEmpty) 'refundTargets': refundTargets,
    if (goalId != null) 'goalId': goalId,
    if (merged != null) 'merged': merged,
    if (excluded != null) 'excluded': excluded,
  };

  factory Transaction.fromJson(Map<String, dynamic> j) {
    return Transaction(
      id: j['id'] as String,
      accountId: j['accountId'] as String,
      type: j['type'] as String,
      amount: (j['amount'] as num).toDouble(),
      fee: (j['fee'] as num?)?.toDouble() ?? 0.0,
      counterparty: j['counterparty'] as String?,
      description: (j['description'] as String?) ?? '',
      category: (j['category'] as String?) ?? 'other',
      date: j['date'] as String,
      balanceAfter: (j['balanceAfter'] as num?)?.toDouble() ?? 0.0,
      txRef: j['txRef'] as String?,
      smsId: (j['smsId'] as String?) ?? '',
      note: j['note'] as String?,
      pairedWith: j['pairedWith'] as String?,
      orig: j['orig'] != null ? OrigTx.fromJson(Map<String, dynamic>.from(j['orig'])) : null,
      noPair: j['noPair'] as bool?,
      refundOf: j['refundOf'] as String?,
      refundTargets: (j['refundTargets'] as List?)?.map((e) => e.toString()).toList(),
      goalId: j['goalId'] as String?,
      merged: j['merged'] as bool?,
      excluded: j['excluded'] as bool?,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == id &&
          other.accountId == accountId &&
          other.type == type &&
          other.amount == amount &&
          other.fee == fee &&
          other.counterparty == counterparty &&
          other.description == description &&
          other.category == category &&
          other.date == date &&
          other.balanceAfter == balanceAfter &&
          other.txRef == txRef &&
          other.smsId == smsId &&
          other.note == note &&
          other.pairedWith == pairedWith &&
          other.orig == orig &&
          other.noPair == noPair &&
          other.refundOf == refundOf &&
          _listEq(other.refundTargets, refundTargets) &&
          other.goalId == goalId &&
          other.merged == merged &&
          other.excluded == excluded);

  @override
  int get hashCode => Object.hashAll([
    id,
    accountId,
    type,
    amount,
    fee,
    counterparty,
    description,
    category,
    date,
    balanceAfter,
    txRef,
    smsId,
    note,
    pairedWith,
    orig,
    noPair,
    refundOf,
    refundTargets == null ? null : Object.hashAll(refundTargets!),
    goalId,
    merged,
    excluded,
  ]);
}

class Account {
  final String id;
  final String name;
  final String bankId;
  final String kind; // 'bank' | 'wallet' | 'cash'
  final String? lastFour;
  final double balance;
  final String lastUpdated;
  final bool isHidden;
  final String color;

  const Account({
    required this.id,
    required this.name,
    required this.bankId,
    required this.kind,
    this.lastFour,
    required this.balance,
    required this.lastUpdated,
    this.isHidden = false,
    required this.color,
  });

  Account copyWith({
    String? id,
    String? name,
    String? bankId,
    String? kind,
    String? lastFour,
    double? balance,
    String? lastUpdated,
    bool? isHidden,
    String? color,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      bankId: bankId ?? this.bankId,
      kind: kind ?? this.kind,
      lastFour: lastFour ?? this.lastFour,
      balance: balance ?? this.balance,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      isHidden: isHidden ?? this.isHidden,
      color: color ?? this.color,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'bankId': bankId,
    'kind': kind,
    if (lastFour != null) 'lastFour': lastFour,
    'balance': balance,
    'lastUpdated': lastUpdated,
    'isHidden': isHidden,
    'color': color,
  };

  factory Account.fromJson(Map<String, dynamic> j) {
    final id = j['id'] as String;
    final old = j['type'] as String?;
    final bankId = (j['bankId'] as String?) ??
        (id == 'cbe_birr'
            ? 'cbe_birr'
            : old == 'cash' || id == 'cash'
                ? 'cash'
                : old == 'telebirr'
                    ? 'telebirr'
                    : 'cbe');
    final kind = (j['kind'] as String?) ??
        (bankId == 'cash'
            ? 'cash'
            : (bankId == 'telebirr' || bankId == 'cbe_birr')
                ? 'wallet'
                : 'bank');
    return Account(
      id: id,
      name: j['name'] as String,
      bankId: bankId,
      kind: kind,
      lastFour: j['lastFour'] as String?,
      balance: (j['balance'] as num).toDouble(),
      lastUpdated: j['lastUpdated'] as String,
      isHidden: (j['isHidden'] as bool?) ?? false,
      color: (j['color'] as String?) ?? '#4A6FA5',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == id &&
          other.name == name &&
          other.bankId == bankId &&
          other.kind == kind &&
          other.lastFour == lastFour &&
          other.balance == balance &&
          other.lastUpdated == lastUpdated &&
          other.isHidden == isHidden &&
          other.color == color);

  @override
  int get hashCode =>
      Object.hash(id, name, bankId, kind, lastFour, balance, lastUpdated, isHidden, color);
}

class Goal {
  final String id;
  final String name;
  final double targetAmount;
  final double allocatedAmount;
  final String color;
  final String createdAt;
  final String? deadline;
  final bool withdrawn;
  final double withdrawnAmount;
  final String? withdrawnAt;

  const Goal({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.allocatedAmount,
    required this.color,
    required this.createdAt,
    this.deadline,
    this.withdrawn = false,
    this.withdrawnAmount = 0.0,
    this.withdrawnAt,
  });

  Goal copyWith({
    String? id,
    String? name,
    double? targetAmount,
    double? allocatedAmount,
    String? color,
    String? createdAt,
    String? deadline,
    bool? withdrawn,
    double? withdrawnAmount,
    String? withdrawnAt,
    bool clearDeadline = false,
  }) {
    return Goal(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmount: targetAmount ?? this.targetAmount,
      allocatedAmount: allocatedAmount ?? this.allocatedAmount,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      deadline: clearDeadline ? null : (deadline ?? this.deadline),
      withdrawn: withdrawn ?? this.withdrawn,
      withdrawnAmount: withdrawnAmount ?? this.withdrawnAmount,
      withdrawnAt: withdrawnAt ?? this.withdrawnAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'targetAmount': targetAmount,
    'allocatedAmount': allocatedAmount,
    'color': color,
    'createdAt': createdAt,
    if (deadline != null) 'deadline': deadline,
    'withdrawn': withdrawn,
    'withdrawnAmount': withdrawnAmount,
    if (withdrawnAt != null) 'withdrawnAt': withdrawnAt,
  };

  factory Goal.fromJson(Map<String, dynamic> j) {
    return Goal(
      id: j['id'] as String,
      name: j['name'] as String,
      targetAmount: (j['targetAmount'] as num).toDouble(),
      allocatedAmount: (j['allocatedAmount'] as num).toDouble(),
      color: (j['color'] as String?) ?? '#1F6E58',
      createdAt: j['createdAt'] as String,
      deadline: j['deadline'] as String?,
      withdrawn: (j['withdrawn'] as bool?) ?? false,
      withdrawnAmount: (j['withdrawnAmount'] as num?)?.toDouble() ?? 0.0,
      withdrawnAt: j['withdrawnAt'] as String?,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Goal &&
          other.id == id &&
          other.name == name &&
          other.targetAmount == targetAmount &&
          other.allocatedAmount == allocatedAmount &&
          other.color == color &&
          other.createdAt == createdAt &&
          other.deadline == deadline &&
          other.withdrawn == withdrawn &&
          other.withdrawnAmount == withdrawnAmount &&
          other.withdrawnAt == withdrawnAt);

  @override
  int get hashCode => Object.hash(
    id,
    name,
    targetAmount,
    allocatedAmount,
    color,
    createdAt,
    deadline,
    withdrawn,
    withdrawnAmount,
    withdrawnAt,
  );
}

class Budget {
  final String id;
  final String category;
  final double amount;
  final String period; // 'monthly' | 'weekly'
  final bool rollover;
  final double rolloverBalance;
  final String? lastProcessedPeriod;

  const Budget({
    required this.id,
    required this.category,
    required this.amount,
    required this.period,
    this.rollover = false,
    this.rolloverBalance = 0.0,
    this.lastProcessedPeriod,
  });

  Budget copyWith({
    String? id,
    String? category,
    double? amount,
    String? period,
    bool? rollover,
    double? rolloverBalance,
    String? lastProcessedPeriod,
  }) {
    return Budget(
      id: id ?? this.id,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      period: period ?? this.period,
      rollover: rollover ?? this.rollover,
      rolloverBalance: rolloverBalance ?? this.rolloverBalance,
      lastProcessedPeriod: lastProcessedPeriod ?? this.lastProcessedPeriod,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category,
    'amount': amount,
    'period': period,
    'rollover': rollover,
    'rolloverBalance': rolloverBalance,
    if (lastProcessedPeriod != null) 'lastProcessedPeriod': lastProcessedPeriod,
  };

  factory Budget.fromJson(Map<String, dynamic> j) {
    return Budget(
      id: j['id'] as String,
      category: j['category'] as String,
      amount: (j['amount'] as num).toDouble(),
      period: (j['period'] as String?) ?? 'monthly',
      rollover: (j['rollover'] as bool?) ?? false,
      rolloverBalance: (j['rolloverBalance'] as num?)?.toDouble() ?? 0.0,
      lastProcessedPeriod: j['lastProcessedPeriod'] as String?,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == id &&
          other.category == category &&
          other.amount == amount &&
          other.period == period &&
          other.rollover == rollover &&
          other.rolloverBalance == rolloverBalance &&
          other.lastProcessedPeriod == lastProcessedPeriod);

  @override
  int get hashCode =>
      Object.hash(id, category, amount, period, rollover, rolloverBalance, lastProcessedPeriod);
}

class Equb {
  final String id;
  final String name;
  final double amount;
  final String frequency; // 'weekly' | 'biweekly' | 'monthly'
  final int members;
  final String startDate;
  final List<int> paidCycles;
  final Map<String, String>? paidAt;
  final int? payoutCycle;
  final bool payoutReceived;
  final String color;

  const Equb({
    required this.id,
    required this.name,
    required this.amount,
    required this.frequency,
    required this.members,
    required this.startDate,
    required this.paidCycles,
    this.paidAt,
    this.payoutCycle,
    this.payoutReceived = false,
    required this.color,
  });

  Equb copyWith({
    String? id,
    String? name,
    double? amount,
    String? frequency,
    int? members,
    String? startDate,
    List<int>? paidCycles,
    Map<String, String>? paidAt,
    int? payoutCycle,
    bool? payoutReceived,
    String? color,
    bool clearPayoutCycle = false,
  }) {
    return Equb(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      frequency: frequency ?? this.frequency,
      members: members ?? this.members,
      startDate: startDate ?? this.startDate,
      paidCycles: paidCycles ?? this.paidCycles,
      paidAt: paidAt ?? this.paidAt,
      payoutCycle: clearPayoutCycle ? null : (payoutCycle ?? this.payoutCycle),
      payoutReceived: payoutReceived ?? this.payoutReceived,
      color: color ?? this.color,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'amount': amount,
    'frequency': frequency,
    'members': members,
    'startDate': startDate,
    'paidCycles': paidCycles,
    if (paidAt != null) 'paidAt': paidAt,
    if (payoutCycle != null) 'payoutCycle': payoutCycle,
    'payoutReceived': payoutReceived,
    'color': color,
  };

  factory Equb.fromJson(Map<String, dynamic> j) {
    return Equb(
      id: j['id'] as String,
      name: j['name'] as String,
      amount: (j['amount'] as num).toDouble(),
      frequency: (j['frequency'] as String?) ?? 'weekly',
      members: (j['members'] as num).toInt(),
      startDate: j['startDate'] as String,
      paidCycles: (j['paidCycles'] as List? ?? const []).map((e) => (e as num).toInt()).toList(),
      paidAt: j['paidAt'] != null ? Map<String, String>.from(j['paidAt']) : null,
      payoutCycle: j['payoutCycle'] != null ? (j['payoutCycle'] as num).toInt() : null,
      payoutReceived: (j['payoutReceived'] as bool?) ?? false,
      color: (j['color'] as String?) ?? '#D99B26',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Equb &&
          other.id == id &&
          other.name == name &&
          other.amount == amount &&
          other.frequency == frequency &&
          other.members == members &&
          other.startDate == startDate &&
          _listEq(other.paidCycles, paidCycles) &&
          _mapEq(other.paidAt, paidAt) &&
          other.payoutCycle == payoutCycle &&
          other.payoutReceived == payoutReceived &&
          other.color == color);

  @override
  int get hashCode => Object.hash(
    id,
    name,
    amount,
    frequency,
    members,
    startDate,
    Object.hashAll(paidCycles),
    payoutCycle,
    payoutReceived,
    color,
  );
}

class IncomeEvent {
  final String id;
  final String at;
  final double amount;
  final String freq; // 'weekly' | 'monthly'
  final double freeAtStart;

  const IncomeEvent({
    required this.id,
    required this.at,
    required this.amount,
    required this.freq,
    required this.freeAtStart,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'at': at,
    'amount': amount,
    'freq': freq,
    'freeAtStart': freeAtStart,
  };

  factory IncomeEvent.fromJson(Map<String, dynamic> j) {
    return IncomeEvent(
      id: j['id'] as String,
      at: j['at'] as String,
      amount: (j['amount'] as num).toDouble(),
      freq: (j['freq'] as String?) ?? 'weekly',
      freeAtStart: (j['freeAtStart'] as num).toDouble(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeEvent &&
          other.id == id &&
          other.at == at &&
          other.amount == amount &&
          other.freq == freq &&
          other.freeAtStart == freeAtStart);

  @override
  int get hashCode => Object.hash(id, at, amount, freq, freeAtStart);
}

class FinanceState {
  List<Account> accounts;
  List<Transaction> transactions;
  List<Goal> goals;
  List<Budget> budgets;
  List<Equb> equbs;
  List<IncomeEvent> incomeEvents;
  List<String> processedSmsIds;
  List<String> skippedSmsIds;
  String? skipSig;
  String? lastSyncDate;
  String theme; // 'light' | 'dark' | 'system'
  String incomeFreq; // 'weekly' | 'monthly'
  int uiVersion;

  FinanceState({
    required this.accounts,
    required this.transactions,
    required this.goals,
    required this.budgets,
    required this.equbs,
    this.incomeEvents = const [],
    this.processedSmsIds = const [],
    this.skippedSmsIds = const [],
    this.skipSig,
    this.lastSyncDate,
    this.theme = 'light',
    this.incomeFreq = 'weekly',
    this.uiVersion = 2,
  });

  FinanceState copyWith({
    List<Account>? accounts,
    List<Transaction>? transactions,
    List<Goal>? goals,
    List<Budget>? budgets,
    List<Equb>? equbs,
    List<IncomeEvent>? incomeEvents,
    List<String>? processedSmsIds,
    List<String>? skippedSmsIds,
    String? skipSig,
    String? lastSyncDate,
    String? theme,
    String? incomeFreq,
    int? uiVersion,
  }) {
    return FinanceState(
      accounts: accounts ?? this.accounts,
      transactions: transactions ?? this.transactions,
      goals: goals ?? this.goals,
      budgets: budgets ?? this.budgets,
      equbs: equbs ?? this.equbs,
      incomeEvents: incomeEvents ?? this.incomeEvents,
      processedSmsIds: processedSmsIds ?? this.processedSmsIds,
      skippedSmsIds: skippedSmsIds ?? this.skippedSmsIds,
      skipSig: skipSig ?? this.skipSig,
      lastSyncDate: lastSyncDate ?? this.lastSyncDate,
      theme: theme ?? this.theme,
      incomeFreq: incomeFreq ?? this.incomeFreq,
      uiVersion: uiVersion ?? this.uiVersion,
    );
  }

  Map<String, dynamic> toJson() => {
    'accounts': accounts.map((a) => a.toJson()).toList(),
    'transactions': transactions.map((t) => t.toJson()).toList(),
    'goals': goals.map((g) => g.toJson()).toList(),
    'budgets': budgets.map((b) => b.toJson()).toList(),
    'equbs': equbs.map((e) => e.toJson()).toList(),
    'incomeEvents': incomeEvents.map((e) => e.toJson()).toList(),
    'processedSmsIds': processedSmsIds,
    'skippedSmsIds': skippedSmsIds,
    if (skipSig != null) 'skipSig': skipSig,
    if (lastSyncDate != null) 'lastSyncDate': lastSyncDate,
    'theme': theme,
    'incomeFreq': incomeFreq,
    'uiVersion': uiVersion,
  };

  factory FinanceState.empty() {
    return FinanceState(
      accounts: [],
      transactions: [],
      goals: [],
      budgets: [],
      equbs: [],
      incomeEvents: [],
      processedSmsIds: [],
      skippedSmsIds: [],
      theme: 'light',
      incomeFreq: 'weekly',
      uiVersion: 2,
    );
  }
}
