import 'dart:math' as math;
import '../entities/models.dart';

String uid() {
  final now = DateTime.now().millisecondsSinceEpoch.toRadixString(36);
  final rnd = math.Random().nextInt(0x7fffffff).toRadixString(36);
  return '$now$rnd';
}

const Map<String, String> kLoanCategoryMigration = {
  'lending': 'transfer',
  'debt_paid': 'transfer',
  'loan_repaid': 'income',
  'borrowed': 'income',
};

String migrateCategory(String cat) {
  return kLoanCategoryMigration[cat] ?? cat;
}

FinanceState normalizeState(dynamic raw) {
  if (raw == null || raw is! Map) {
    return FinanceState.empty();
  }
  final map = Map<String, dynamic>.from(raw);

  // Migration of old keys: allowances -> incomeEvents, allowanceFreq -> incomeFreq
  final oldFreq = map['allowanceFreq'] as String?;
  final oldEvents = map['allowances'];
  final incomeFreq = (map['incomeFreq'] as String?) ??
      (oldFreq == 'monthly' ? 'monthly' : 'weekly');

  List<IncomeEvent> incomeEvents;
  if (map['incomeEvents'] is List) {
    incomeEvents = (map['incomeEvents'] as List)
        .map((e) => IncomeEvent.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  } else if (oldEvents is List) {
    incomeEvents = oldEvents
        .map((e) => IncomeEvent.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  } else {
    incomeEvents = [];
  }

  // UI Version & Theme migration
  var uiVersion = (map['uiVersion'] as num?)?.toInt() ?? 2;
  var theme = (map['theme'] as String?) ?? 'light';
  if (map['uiVersion'] != null && (map['uiVersion'] as num).toInt() < 2) {
    theme = 'light';
    uiVersion = 2;
  }

  // Accounts
  final accounts = (map['accounts'] as List? ?? const [])
      .map((a) => Account.fromJson(Map<String, dynamic>.from(a as Map)))
      .toList();

  // Transactions + Loan migration
  final transactions = (map['transactions'] as List? ?? const [])
      .map((t) {
        final tm = Map<String, dynamic>.from(t as Map);
        final tx = Transaction.fromJson(tm);
        final newCategory = migrateCategory(tx.category);
        OrigTx? newOrig;
        if (tx.orig != null) {
          newOrig = OrigTx(
            type: tx.orig!.type,
            category: migrateCategory(tx.orig!.category),
            description: tx.orig!.description,
          );
        }
        return tx.copyWith(
          category: newCategory,
          orig: newOrig,
        );
      })
      .toList();

  // Goals
  final goals = (map['goals'] as List? ?? const [])
      .map((g) => Goal.fromJson(Map<String, dynamic>.from(g as Map)))
      .toList();

  // Budgets
  final budgets = (map['budgets'] as List? ?? const [])
      .map((b) {
        final bm = Map<String, dynamic>.from(b as Map);
        return Budget(
          id: (bm['id'] as String?) ?? uid(),
          category: migrateCategory((bm['category'] as String?) ?? 'other'),
          amount: (bm['amount'] as num?)?.toDouble() ?? 0.0,
          period: (bm['period'] as String?) == 'weekly' ? 'weekly' : 'monthly',
          rollover: (bm['rollover'] as bool?) ?? false,
          rolloverBalance: (bm['rolloverBalance'] as num?)?.toDouble() ?? 0.0,
          lastProcessedPeriod: bm['lastProcessedPeriod'] as String?,
        );
      })
      .toList();

  // Equbs
  final equbs = (map['equbs'] as List? ?? const [])
      .map((e) => Equb.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();

  final processedSmsIds = List<String>.from(map['processedSmsIds'] as List? ?? const []);
  final skippedSmsIds = List<String>.from(map['skippedSmsIds'] as List? ?? const []);
  if (skippedSmsIds.length > 5000) {
    skippedSmsIds.removeRange(0, skippedSmsIds.length - 5000);
  }

  final skipSig = map['skipSig'] as String?;
  final lastSyncDate = map['lastSyncDate'] as String?;

  return FinanceState(
    accounts: accounts,
    transactions: transactions,
    goals: goals,
    budgets: budgets,
    equbs: equbs,
    incomeEvents: incomeEvents,
    processedSmsIds: processedSmsIds,
    skippedSmsIds: skippedSmsIds,
    skipSig: skipSig,
    lastSyncDate: lastSyncDate,
    theme: (theme == 'dark' || theme == 'system') ? theme : 'light',
    incomeFreq: incomeFreq == 'monthly' ? 'monthly' : 'weekly',
    uiVersion: uiVersion,
  );
}
