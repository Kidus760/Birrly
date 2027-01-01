import 'dart:convert';
import '../entities/models.dart';
import 'normalize.dart';

String _pad2(int n) => n < 10 ? '0$n' : '$n';

String makeBackup(FinanceState state, [DateTime? now]) {
  final d = now ?? DateTime.now().toUtc();
  final map = {
    'app': 'Birrly',
    'format': 2,
    'exportedAt': d.toIso8601String(),
    'data': state.toJson(),
  };
  return const JsonEncoder.withIndent('  ').convert(map);
}

String backupFileName([DateTime? now]) {
  final d = now ?? DateTime.now();
  return 'birrly-backup-${d.year}-${_pad2(d.month)}-${_pad2(d.day)}.json';
}

class BackupMeta {
  BackupMeta({
    this.exportedAt,
    required this.accounts,
    required this.transactions,
    required this.goals,
    required this.equbs,
    required this.budgets,
  });

  final String? exportedAt;
  final int accounts;
  final int transactions;
  final int goals;
  final int equbs;
  final int budgets;
}

class ParseBackupResult {
  ParseBackupResult({required this.state, required this.meta});
  final FinanceState state;
  final BackupMeta meta;
}

ParseBackupResult parseBackup(String text) {
  dynamic raw;
  try {
    raw = jsonDecode(text);
  } catch (_) {
    throw Exception('This file is not a Birrly backup (it could not be read).');
  }

  final data = (raw is Map && raw['app'] == 'Birrly' && raw['data'] != null)
      ? raw['data']
      : raw;

  if (data == null ||
      data is! Map<String, dynamic> && data is! Map ||
      (data as Map)['accounts'] is! List ||
      data['transactions'] is! List) {
    throw Exception('This file is not a Birrly backup.');
  }

  final state = normalizeState(Map<String, dynamic>.from(data));
  return ParseBackupResult(
    state: state,
    meta: BackupMeta(
      exportedAt: (raw is Map && raw['app'] == 'Birrly') ? raw['exportedAt'] as String? : null,
      accounts: state.accounts.length,
      transactions: state.transactions.length,
      goals: state.goals.length,
      equbs: state.equbs.length,
      budgets: state.budgets.length,
    ),
  );
}
