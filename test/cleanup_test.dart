import 'package:flutter_test/flutter_test.dart';
import 'package:birrly_domain/birrly_domain.dart';

void main() {
  group('Cleanup & Pairing Tests', () {
    test('Same SMS twice (same balance, within 10 min) -> one transaction', () {
      final acc = Account(
        id: 'cbe_1111',
        name: 'CBE',
        bankId: 'cbe',
        kind: 'bank',
        balance: 1000,
        lastUpdated: '2026-10-01T12:00:00Z',
        color: '#4A6FA5',
      );
      final t1 = Transaction(
        id: 'tx_1',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 100,
        fee: 0,
        description: 'Debited',
        category: 'other',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 900,
        smsId: '1',
      );
      final t2 = Transaction(
        id: 'tx_2',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 100,
        fee: 0,
        description: 'Debited',
        category: 'other',
        date: '2026-10-01T12:02:00Z',
        balanceAfter: 900,
        smsId: '2',
      );

      final state = FinanceState(
        accounts: [acc],
        transactions: [t1, t2],
        goals: [],
        budgets: [],
        equbs: [],
        processedSmsIds: ['1', '2'],
      );

      final cleaned = cleanupState(state);
      expect(cleaned.transactions.length, 1);
      expect(cleaned.transactions.first.id, 'tx_1');
    });

    test('Direction fixes: incoming transfer -> income, outgoing income -> transfer', () {
      final t1 = Transaction(
        id: 'tx_1',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 500,
        fee: 0,
        description: 'Credited',
        category: 'transfer',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 1500,
        smsId: '1',
      );
      final t2 = Transaction(
        id: 'tx_2',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 200,
        fee: 0,
        description: 'Debited',
        category: 'income',
        date: '2026-10-01T12:05:00Z',
        balanceAfter: 1300,
        smsId: '2',
      );

      final state = FinanceState(
        accounts: [],
        transactions: [t1, t2],
        goals: [],
        budgets: [],
        equbs: [],
        processedSmsIds: ['1', '2'],
      );

      final cleaned = cleanupState(state);
      expect(cleaned.transactions[0].category, 'income');
      expect(cleaned.transactions[1].category, 'transfer');
    });

    test('Receive 1,000 from Person A & send 1,000 to Person B within 15 min stays 2 separate transactions; manual Own Transfer pairs & reverts', () {
      final accCbe = Account(id: 'cbe_1111', name: 'CBE', bankId: 'cbe', kind: 'bank', balance: 5000, lastUpdated: '2026-10-01T12:00:00Z', color: '#4A6FA5');
      final accTb = Account(id: 'telebirr', name: 'Telebirr', bankId: 'telebirr', kind: 'wallet', balance: 2000, lastUpdated: '2026-10-01T12:05:00Z', color: '#1F6E58');

      final tOut = Transaction(
        id: 'tx_cbe',
        accountId: 'cbe_1111',
        type: 'transfer_out',
        amount: 1000,
        fee: 0.61,
        description: 'Sent to Person B',
        category: 'transfer',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 3999.39,
        smsId: 'cbe_1',
      );
      final tIn = Transaction(
        id: 'tx_tb',
        accountId: 'telebirr',
        type: 'income',
        amount: 1000,
        fee: 0,
        description: 'Received from Person A',
        category: 'income',
        date: '2026-10-01T12:03:00Z',
        balanceAfter: 3000,
        smsId: 'tb_1',
      );

      final state = FinanceState(
        accounts: [accCbe, accTb],
        transactions: [tOut, tIn],
        goals: [],
        budgets: [],
        equbs: [],
        processedSmsIds: ['cbe_1', 'tb_1'],
      );

      // Automatic pairing must NOT merge normal spend & income even within 15 min
      final autoState = matchOwnTransfers(state);
      expect(visibleTransactions(autoState).length, 2);
      expect(autoState.transactions.firstWhere((t) => t.id == 'tx_cbe').type, 'transfer_out');
      expect(autoState.transactions.firstWhere((t) => t.id == 'tx_tb').type, 'income');
      expect(autoState.transactions.firstWhere((t) => t.id == 'tx_tb').merged, isNull);

      // User manually marks it as Own Transfer -> pairs both halves
      final pairedState = convertToOwnTransfer(autoState, 'tx_cbe');
      final txOut = pairedState.transactions.firstWhere((t) => t.id == 'tx_cbe');
      final txIn = pairedState.transactions.firstWhere((t) => t.id == 'tx_tb');

      expect(txOut.type, 'transfer_own');
      expect(txOut.category, 'transfer_own');
      expect(txOut.pairedWith, 'tx_tb');
      expect(txOut.merged, isNull);
      expect(txOut.description, 'Own transfer to Telebirr');

      expect(txIn.type, 'transfer_own');
      expect(txIn.category, 'transfer_own');
      expect(txIn.pairedWith, 'tx_cbe');
      expect(txIn.merged, true);

      // Changing category reverts both
      final unlinked = setTxCategory(pairedState, 'tx_cbe', 'food');
      final unlinkedOut = unlinked.transactions.firstWhere((t) => t.id == 'tx_cbe');
      final unlinkedIn = unlinked.transactions.firstWhere((t) => t.id == 'tx_tb');

      expect(unlinkedOut.type, 'transfer_out');
      expect(unlinkedOut.category, 'food');
      expect(unlinkedOut.noPair, true);
      expect(unlinkedOut.pairedWith, isNull);

      expect(unlinkedIn.type, 'income');
      expect(unlinkedIn.category, 'income');
      expect(unlinkedIn.noPair, true);
      expect(unlinkedIn.merged, isNull);
    });

    test('Own transfer with sender account muted still shows visible receiver half', () {
      final accMuted = Account(
        id: 'awash_6503',
        name: 'Awash',
        bankId: 'awash',
        kind: 'bank',
        balance: 5000,
        lastUpdated: '2026-10-01T12:00:00Z',
        isHidden: true,
        color: '#C08457',
      );
      final accTb = Account(
        id: 'telebirr',
        name: 'Telebirr',
        bankId: 'telebirr',
        kind: 'wallet',
        balance: 20000,
        lastUpdated: '2026-10-01T12:02:00Z',
        isHidden: false,
        color: '#1F6E58',
      );
      final tOut = Transaction(
        id: 'tx_awash',
        accountId: 'awash_6503',
        type: 'transfer_out',
        amount: 20000,
        fee: 0,
        description: 'Sent to Telebirr',
        category: 'transfer',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 5000,
        smsId: 'a1',
      );
      final tIn = Transaction(
        id: 'tx_tb',
        accountId: 'telebirr',
        type: 'income',
        amount: 20000,
        fee: 0,
        description: 'Received from Awash',
        category: 'income',
        date: '2026-10-01T12:02:00Z',
        balanceAfter: 20000,
        smsId: 't1',
      );

      final pairedState = convertToOwnTransfer(FinanceState(
        accounts: [accMuted, accTb],
        transactions: [tOut, tIn],
        goals: [],
        budgets: [],
        equbs: [],
      ), 'tx_awash');

      final vis = visibleTransactions(pairedState);
      expect(vis.length, 1);
      expect(vis.first.id, 'tx_tb');
    });

    test('Cleanup clears goalId when goal was deleted', () {
      final tx = Transaction(
        id: 'tx_1',
        accountId: 'telebirr',
        type: 'expense',
        amount: 500,
        fee: 0,
        description: 'Cake',
        category: 'food',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 1000,
        smsId: 's1',
        goalId: 'deleted_goal',
      );
      final cleaned = cleanupState(FinanceState(
        accounts: [],
        transactions: [tx],
        goals: [],
        budgets: [],
        equbs: [],
      ));
      expect(cleaned.transactions.first.goalId, isNull);
    });

    test('Cleanup prunes deleted refundTargets while preserving valid targets', () {
      final exp1 = Transaction(
        id: 'exp_valid',
        accountId: 'telebirr',
        type: 'expense',
        amount: 200,
        fee: 0,
        description: 'Coffee',
        category: 'food',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 800,
        smsId: 'c1',
      );
      final inc = Transaction(
        id: 'inc_1',
        accountId: 'telebirr',
        type: 'income',
        amount: 500,
        fee: 0,
        description: 'Repayment',
        category: 'income',
        date: '2026-10-02T12:00:00Z',
        balanceAfter: 1300,
        smsId: 'c2',
        refundOf: 'exp_missing',
        refundTargets: ['exp_missing', 'exp_valid'],
      );
      final cleaned = cleanupState(FinanceState(
        accounts: [],
        transactions: [exp1, inc],
        goals: [],
        budgets: [],
        equbs: [],
      ));
      final cleanedInc = cleaned.transactions.firstWhere((t) => t.id == 'inc_1');
      expect(cleanedInc.effectiveRefundTargets, ['exp_valid']);
      expect(cleanedInc.refundOf, 'exp_valid');
      expect(cleanedInc.refundTargets, isNull);
    });
  });
}
