// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrigTx _$OrigTxFromJson(Map<String, dynamic> json) => _OrigTx(
  type: json['type'] as String,
  category: json['category'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$OrigTxToJson(_OrigTx instance) => <String, dynamic>{
  'type': instance.type,
  'category': instance.category,
  'description': ?instance.description,
};

_Transaction _$TransactionFromJson(Map<String, dynamic> json) => _Transaction(
  id: json['id'] as String,
  accountId: json['accountId'] as String,
  type: json['type'] as String,
  amount: (json['amount'] as num).toDouble(),
  fee: (json['fee'] as num?)?.toDouble() ?? 0.0,
  counterparty: json['counterparty'] as String?,
  description: json['description'] as String? ?? '',
  category: json['category'] as String? ?? 'other',
  date: json['date'] as String,
  balanceAfter: (json['balanceAfter'] as num?)?.toDouble() ?? 0.0,
  txRef: json['txRef'] as String?,
  smsId: json['smsId'] as String? ?? '',
  note: json['note'] as String?,
  pairedWith: json['pairedWith'] as String?,
  orig: json['orig'] == null
      ? null
      : OrigTx.fromJson(json['orig'] as Map<String, dynamic>),
  noPair: json['noPair'] as bool?,
  refundOf: json['refundOf'] as String?,
  refundTargets: _refundTargetsFromJson(json['refundTargets'] as List?),
  goalId: json['goalId'] as String?,
  merged: json['merged'] as bool?,
  excluded: json['excluded'] as bool?,
);

Map<String, dynamic> _$TransactionToJson(_Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountId': instance.accountId,
      'type': instance.type,
      'amount': instance.amount,
      'fee': instance.fee,
      'counterparty': ?instance.counterparty,
      'description': instance.description,
      'category': instance.category,
      'date': instance.date,
      'balanceAfter': instance.balanceAfter,
      'txRef': ?instance.txRef,
      'smsId': instance.smsId,
      'note': ?instance.note,
      'pairedWith': ?instance.pairedWith,
      'orig': ?instance.orig?.toJson(),
      'noPair': ?instance.noPair,
      'refundOf': ?instance.refundOf,
      'refundTargets': ?_refundTargetsToJson(instance.refundTargets),
      'goalId': ?instance.goalId,
      'merged': ?instance.merged,
      'excluded': ?instance.excluded,
    };

_Account _$AccountFromJson(Map<String, dynamic> json) => _Account(
  id: json['id'] as String,
  name: json['name'] as String,
  bankId: _accountBankId(json, 'bankId') as String,
  kind: _accountKind(json, 'kind') as String,
  lastFour: json['lastFour'] as String?,
  balance: (json['balance'] as num).toDouble(),
  lastUpdated: json['lastUpdated'] as String,
  isHidden: json['isHidden'] as bool? ?? false,
  color: json['color'] as String? ?? '#4A6FA5',
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'bankId': instance.bankId,
  'kind': instance.kind,
  'lastFour': ?instance.lastFour,
  'balance': instance.balance,
  'lastUpdated': instance.lastUpdated,
  'isHidden': instance.isHidden,
  'color': instance.color,
};

_Goal _$GoalFromJson(Map<String, dynamic> json) => _Goal(
  id: json['id'] as String,
  name: json['name'] as String,
  targetAmount: (json['targetAmount'] as num).toDouble(),
  allocatedAmount: (json['allocatedAmount'] as num).toDouble(),
  color: json['color'] as String? ?? '#1F6E58',
  createdAt: json['createdAt'] as String,
  deadline: json['deadline'] as String?,
  withdrawn: json['withdrawn'] as bool? ?? false,
  withdrawnAmount: (json['withdrawnAmount'] as num?)?.toDouble() ?? 0.0,
  withdrawnAt: json['withdrawnAt'] as String?,
);

Map<String, dynamic> _$GoalToJson(_Goal instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'targetAmount': instance.targetAmount,
  'allocatedAmount': instance.allocatedAmount,
  'color': instance.color,
  'createdAt': instance.createdAt,
  'deadline': ?instance.deadline,
  'withdrawn': instance.withdrawn,
  'withdrawnAmount': instance.withdrawnAmount,
  'withdrawnAt': ?instance.withdrawnAt,
};

_Budget _$BudgetFromJson(Map<String, dynamic> json) => _Budget(
  id: json['id'] as String,
  category: json['category'] as String,
  amount: (json['amount'] as num).toDouble(),
  period: json['period'] as String? ?? 'monthly',
  rollover: json['rollover'] as bool? ?? false,
  rolloverBalance: (json['rolloverBalance'] as num?)?.toDouble() ?? 0.0,
  lastProcessedPeriod: json['lastProcessedPeriod'] as String?,
);

Map<String, dynamic> _$BudgetToJson(_Budget instance) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'amount': instance.amount,
  'period': instance.period,
  'rollover': instance.rollover,
  'rolloverBalance': instance.rolloverBalance,
  'lastProcessedPeriod': ?instance.lastProcessedPeriod,
};

_Equb _$EqubFromJson(Map<String, dynamic> json) => _Equb(
  id: json['id'] as String,
  name: json['name'] as String,
  amount: (json['amount'] as num).toDouble(),
  frequency: json['frequency'] as String? ?? 'weekly',
  members: (json['members'] as num).toInt(),
  startDate: json['startDate'] as String,
  paidCycles:
      (json['paidCycles'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      [],
  paidAt: (json['paidAt'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  payoutCycle: (json['payoutCycle'] as num?)?.toInt(),
  payoutReceived: json['payoutReceived'] as bool? ?? false,
  color: json['color'] as String? ?? '#D99B26',
);

Map<String, dynamic> _$EqubToJson(_Equb instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'amount': instance.amount,
  'frequency': instance.frequency,
  'members': instance.members,
  'startDate': instance.startDate,
  'paidCycles': instance.paidCycles,
  'paidAt': ?instance.paidAt,
  'payoutCycle': ?instance.payoutCycle,
  'payoutReceived': instance.payoutReceived,
  'color': instance.color,
};

_IncomeEvent _$IncomeEventFromJson(Map<String, dynamic> json) => _IncomeEvent(
  id: json['id'] as String,
  at: json['at'] as String,
  amount: (json['amount'] as num).toDouble(),
  freq: json['freq'] as String? ?? 'weekly',
  freeAtStart: (json['freeAtStart'] as num).toDouble(),
);

Map<String, dynamic> _$IncomeEventToJson(_IncomeEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'at': instance.at,
      'amount': instance.amount,
      'freq': instance.freq,
      'freeAtStart': instance.freeAtStart,
    };

_FinanceState _$FinanceStateFromJson(Map<String, dynamic> json) =>
    _FinanceState(
      accounts: (json['accounts'] as List<dynamic>)
          .map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      goals: (json['goals'] as List<dynamic>)
          .map((e) => Goal.fromJson(e as Map<String, dynamic>))
          .toList(),
      budgets: (json['budgets'] as List<dynamic>)
          .map((e) => Budget.fromJson(e as Map<String, dynamic>))
          .toList(),
      equbs: (json['equbs'] as List<dynamic>)
          .map((e) => Equb.fromJson(e as Map<String, dynamic>))
          .toList(),
      incomeEvents:
          (json['incomeEvents'] as List<dynamic>?)
              ?.map((e) => IncomeEvent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <IncomeEvent>[],
      processedSmsIds:
          (json['processedSmsIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      skippedSmsIds:
          (json['skippedSmsIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      skipSig: json['skipSig'] as String?,
      lastSyncDate: json['lastSyncDate'] as String?,
      theme: json['theme'] as String? ?? 'light',
      incomeFreq: json['incomeFreq'] as String? ?? 'weekly',
      uiVersion: (json['uiVersion'] as num?)?.toInt() ?? 2,
    );

Map<String, dynamic> _$FinanceStateToJson(_FinanceState instance) =>
    <String, dynamic>{
      'accounts': instance.accounts.map((e) => e.toJson()).toList(),
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
      'goals': instance.goals.map((e) => e.toJson()).toList(),
      'budgets': instance.budgets.map((e) => e.toJson()).toList(),
      'equbs': instance.equbs.map((e) => e.toJson()).toList(),
      'incomeEvents': instance.incomeEvents.map((e) => e.toJson()).toList(),
      'processedSmsIds': instance.processedSmsIds,
      'skippedSmsIds': instance.skippedSmsIds,
      'skipSig': ?instance.skipSig,
      'lastSyncDate': ?instance.lastSyncDate,
      'theme': instance.theme,
      'incomeFreq': instance.incomeFreq,
      'uiVersion': instance.uiVersion,
    };
