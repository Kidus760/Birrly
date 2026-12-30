import 'package:flutter_test/flutter_test.dart';
import 'package:birrly_domain/birrly_domain.dart';

void main() {
  group('Models & Dates Test', () {
    test('fmt and date helpers', () {
      expect(fmt(1234.5), '1,234.50');
      expect(fmt(-50.0), '-50.00');
      expect(fmt(0), '0.00');

      final mon = DateTime(2026, 11, 9); // Monday
      expect(startOfWeek(mon).weekday, 1);
      final wed = DateTime(2026, 11, 11);
      expect(startOfWeek(wed).day, 9);

      expect(monthKey(DateTime(2026, 4, 15)), '2026-04');
    });

    test('Round-trip serialization of FinanceState', () {
      final state = FinanceState(
        accounts: [
          Account(
            id: 'cbe_1111',
            name: 'CBE Main',
            bankId: 'cbe',
            kind: 'bank',
            lastFour: '1111',
            balance: 5000.0,
            lastUpdated: '2026-11-10T12:00:00Z',
            color: '#4A6FA5',
          ),
        ],
        transactions: [
          Transaction(
            id: 'tx_1',
            accountId: 'cbe_1111',
            type: 'expense',
            amount: 150.0,
            fee: 0.5,
            description: 'Lunch',
            category: 'food',
            date: '2026-11-10T12:00:00Z',
            balanceAfter: 4849.5,
            smsId: 'sms_100',
          ),
          Transaction(
            id: 'tx_2',
            accountId: 'cbe_1111',
            type: 'income',
            amount: 200.0,
            fee: 0.0,
            description: 'Split back',
            category: 'income',
            date: '2026-11-11T12:00:00Z',
            balanceAfter: 5049.5,
            smsId: 'sms_101',
            refundOf: 'tx_1',
            refundTargets: ['tx_1', 'tx_other'],
          ),
        ],
        goals: [
          Goal(
            id: 'g_1',
            name: 'Emergency',
            targetAmount: 10000.0,
            allocatedAmount: 2000.0,
            color: '#1F6E58',
            createdAt: '2026-11-01T00:00:00Z',
          ),
        ],
        budgets: [
          Budget(
            id: 'b_1',
            category: 'food',
            amount: 3000.0,
            period: 'monthly',
            rollover: true,
            rolloverBalance: 200.0,
          ),
        ],
        equbs: [
          Equb(
            id: 'eq_1',
            name: 'Office Equb',
            amount: 500.0,
            frequency: 'weekly',
            members: 12,
            startDate: '2026-10-16',
            paidCycles: [0, 1, 2],
            color: '#D99B26',
          ),
        ],
        incomeEvents: [
          IncomeEvent(
            id: 'inc_1',
            at: '2026-11-10T09:00:00Z',
            amount: 1500.0,
            freq: 'weekly',
            freeAtStart: 3000.0,
          ),
        ],
        processedSmsIds: ['sms_100'],
        skippedSmsIds: ['sms_99'],
        theme: 'dark',
        incomeFreq: 'weekly',
        uiVersion: 2,
      );

      final jsonMap = state.toJson();
      final restored = normalizeState(jsonMap);

      expect(restored.accounts.length, 1);
      expect(restored.accounts.first.id, 'cbe_1111');
      expect(restored.transactions.first.amount, 150.0);
      expect(restored.transactions[1].effectiveRefundTargets, ['tx_1', 'tx_other']);
      expect(restored.goals.first.allocatedAmount, 2000.0);
      expect(restored.budgets.first.rolloverBalance, 200.0);
      expect(restored.equbs.first.paidCycles, [0, 1, 2]);
      expect(restored.incomeEvents.first.amount, 1500.0);
      expect(restored.theme, 'dark');
    });

    test('Loads and migrates Update 15 legacy JSON', () {
      final legacy = {
        'accounts': [
          {
            'id': 'telebirr',
            'name': 'Telebirr Wallet',
            'type': 'telebirr',
            'balance': 1200.50,
            'lastUpdated': '2026-10-01T12:00:00Z',
            'color': '#00c389',
          },
          {
            'id': 'cbe_2222',
            'name': 'CBE',
            'type': 'cbe',
            'lastFour': '2222',
            'balance': 8000.0,
            'lastUpdated': '2026-10-01T12:00:00Z',
            'color': '#4d96ff',
          },
          {
            'id': 'cash',
            'name': 'Cash',
            'type': 'cash',
            'balance': 300.0,
            'lastUpdated': '2026-10-01T12:00:00Z',
            'color': '#ffb02e',
          }
        ],
        'transactions': [
          {
            'id': 't1',
            'accountId': 'telebirr',
            'type': 'expense',
            'amount': 500.0,
            'fee': 0,
            'description': 'Lent to John',
            'category': 'lending',
            'date': '2026-10-02T10:00:00Z',
            'balanceAfter': 700.50,
            'smsId': 's1',
            'orig': {
              'type': 'expense',
              'category': 'debt_paid',
              'description': 'Original debt'
            }
          },
          {
            'id': 't2',
            'accountId': 'telebirr',
            'type': 'income',
            'amount': 200.0,
            'fee': 0,
            'description': 'Repaid by Mary',
            'category': 'loan_repaid',
            'date': '2026-10-03T10:00:00Z',
            'balanceAfter': 900.50,
            'smsId': 's2',
          },
          {
            'id': 't3',
            'accountId': 'telebirr',
            'type': 'income',
            'amount': 300.0,
            'fee': 0,
            'description': 'Borrowed from Alex',
            'category': 'borrowed',
            'date': '2026-10-04T10:00:00Z',
            'balanceAfter': 1200.50,
            'smsId': 's3',
          }
        ],
        'budgets': [
          {
            'category': 'food',
            'amount': 2000.0,
          }
        ],
        'allowances': [
          {
            'id': 'a1',
            'at': '2026-10-01T08:00:00Z',
            'amount': 1500.0,
            'freq': 'weekly',
            'freeAtStart': 5000.0,
          }
        ],
        'allowanceFreq': 'weekly',
        'unrecognized': ['unrec1', 'unrec2'],
        'uiVersion': 1,
        'theme': 'dark',
      };

      final normalized = normalizeState(legacy);

      // Accounts migrated
      expect(normalized.accounts[0].bankId, 'telebirr');
      expect(normalized.accounts[0].kind, 'wallet');
      expect(normalized.accounts[1].bankId, 'cbe');
      expect(normalized.accounts[1].kind, 'bank');
      expect(normalized.accounts[2].bankId, 'cash');
      expect(normalized.accounts[2].kind, 'cash');

      // Loan categories migrated
      expect(normalized.transactions[0].category, 'transfer');
      expect(normalized.transactions[0].orig!.category, 'transfer');
      expect(normalized.transactions[1].category, 'income');
      expect(normalized.transactions[2].category, 'income');

      // Budgets migrated
      expect(normalized.budgets[0].id, isNotEmpty);
      expect(normalized.budgets[0].period, 'monthly');
      expect(normalized.budgets[0].rollover, false);

      // Allowance migrated to incomeEvents
      expect(normalized.incomeEvents.length, 1);
      expect(normalized.incomeEvents[0].id, 'a1');
      expect(normalized.incomeFreq, 'weekly');

      // uiVersion < 2 resets to light theme and uiVersion 2
      expect(normalized.uiVersion, 2);
      expect(normalized.theme, 'light');
    });
  });
}
