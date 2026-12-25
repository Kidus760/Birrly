import 'package:freezed_annotation/freezed_annotation.dart';

import 'category.dart';

part 'models.freezed.dart';
part 'models.g.dart';

@freezed
abstract class OrigTx with _$OrigTx {
  const factory OrigTx({
    required String type,
    required String category,
    String? description,
  }) = _OrigTx;

  factory OrigTx.fromJson(Map<String, dynamic> json) => _$OrigTxFromJson(json);
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class Transaction with _$Transaction {
  const Transaction._();

  const factory Transaction({
    required String id,
    required String accountId,
    required String type,
    required double amount,
    @JsonKey(defaultValue: 0.0) required double fee,
    String? counterparty,
    @JsonKey(defaultValue: '') required String description,
    @JsonKey(defaultValue: 'other') required String category,
    required String date,
    @JsonKey(defaultValue: 0.0) required double balanceAfter,
    String? txRef,
    @JsonKey(defaultValue: '') required String smsId,
    String? note,
    String? pairedWith,
    OrigTx? orig,
    bool? noPair,
    String? refundOf,
    @JsonKey(fromJson: _refundTargetsFromJson, toJson: _refundTargetsToJson)
    List<String>? refundTargets,
    String? goalId,
    bool? merged,
    bool? excluded,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  CategoryMeta get categoryMetaInfo => categoryMeta(category);

  /// Combine legacy and current refund links without empty or duplicate IDs.
  List<String> get effectiveRefundTargets => {
    ...?refundTargets?.where((id) => id.isNotEmpty),
    if (refundOf != null && refundOf!.isNotEmpty) refundOf!,
  }.toList();
}

@freezed
abstract class Account with _$Account {
  const factory Account({
    required String id,
    required String name,
    @JsonKey(readValue: _accountBankId) required String bankId,
    @JsonKey(readValue: _accountKind) required String kind,
    String? lastFour,
    required double balance,
    required String lastUpdated,
    @Default(false) bool isHidden,
    @JsonKey(defaultValue: '#4A6FA5') required String color,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
}

@freezed
abstract class Goal with _$Goal {
  const factory Goal({
    required String id,
    required String name,
    required double targetAmount,
    required double allocatedAmount,
    @JsonKey(defaultValue: '#1F6E58') required String color,
    required String createdAt,
    String? deadline,
    @Default(false) bool withdrawn,
    @Default(0.0) double withdrawnAmount,
    String? withdrawnAt,
  }) = _Goal;

  factory Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);
}

@freezed
abstract class Budget with _$Budget {
  const factory Budget({
    required String id,
    required String category,
    required double amount,
    @JsonKey(defaultValue: 'monthly') required String period,
    @Default(false) bool rollover,
    @Default(0.0) double rolloverBalance,
    String? lastProcessedPeriod,
  }) = _Budget;

  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class Equb with _$Equb {
  const factory Equb({
    required String id,
    required String name,
    required double amount,
    @JsonKey(defaultValue: 'weekly') required String frequency,
    required int members,
    required String startDate,
    @JsonKey(defaultValue: <int>[]) required List<int> paidCycles,
    Map<String, String>? paidAt,
    int? payoutCycle,
    @Default(false) bool payoutReceived,
    @JsonKey(defaultValue: '#D99B26') required String color,
  }) = _Equb;

  factory Equb.fromJson(Map<String, dynamic> json) => _$EqubFromJson(json);
}

@freezed
abstract class IncomeEvent with _$IncomeEvent {
  const factory IncomeEvent({
    required String id,
    required String at,
    required double amount,
    @JsonKey(defaultValue: 'weekly') required String freq,
    required double freeAtStart,
  }) = _IncomeEvent;

  factory IncomeEvent.fromJson(Map<String, dynamic> json) =>
      _$IncomeEventFromJson(json);
}

/// Mutable application state; preserve assignment and shallow-copy semantics.
@unfreezed
abstract class FinanceState with _$FinanceState {
  factory FinanceState({
    required List<Account> accounts,
    required List<Transaction> transactions,
    required List<Goal> goals,
    required List<Budget> budgets,
    required List<Equb> equbs,
    @Default(<IncomeEvent>[]) List<IncomeEvent> incomeEvents,
    @Default(<String>[]) List<String> processedSmsIds,
    @Default(<String>[]) List<String> skippedSmsIds,
    String? skipSig,
    String? lastSyncDate,
    @Default('light') String theme,
    @Default('weekly') String incomeFreq,
    @Default(2) int uiVersion,
  }) = _FinanceState;

  /// Decode current-schema data. Legacy state migration uses normalizeState.
  factory FinanceState.fromJson(Map<String, dynamic> json) =>
      _$FinanceStateFromJson(json);

  factory FinanceState.empty() => FinanceState(
    accounts: [],
    transactions: [],
    goals: [],
    budgets: [],
    equbs: [],
    incomeEvents: [],
    processedSmsIds: [],
    skippedSmsIds: [],
  );
}

// These adapters encode legacy data rules, not serialization boilerplate.
List<String>? _refundTargetsFromJson(List<dynamic>? value) =>
    value?.map((id) => id.toString()).toList();

List<String>? _refundTargetsToJson(List<String>? value) =>
    value == null || value.isEmpty ? null : value;

Object? _accountBankId(Map json, String key) =>
    json['bankId'] ??
    (json['id'] == 'cbe_birr'
        ? 'cbe_birr'
        : json['type'] == 'cash' || json['id'] == 'cash'
        ? 'cash'
        : json['type'] == 'telebirr'
        ? 'telebirr'
        : 'cbe');

Object? _accountKind(Map json, String key) {
  if (json['kind'] != null) return json['kind'];
  return switch (_accountBankId(json, 'bankId')) {
    'cash' => 'cash',
    'telebirr' || 'cbe_birr' => 'wallet',
    _ => 'bank',
  };
}
