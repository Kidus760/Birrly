import 'package:flutter_test/flutter_test.dart';
import 'package:birrly_domain/birrly_domain.dart';

void main() {
  group('Compute & Money Logic Scenarios (Guide Section I)', () {
    test('Scenario 1 & 2: Income cycle 1500 -> spend 1000 -> receive 200 -> goal 300', () {
      final now = DateTime(2026, 11, 10, 14, 0, 0);
      final acc = Account(id: 'cbe_1111', name: 'CBE', bankId: 'cbe', kind: 'bank', balance: 700, lastUpdated: '2026-11-10T14:00:00Z', color: '#4A6FA5');
      final ev = IncomeEvent(
        id: 'ev_1',
        at: '2026-11-10T10:00:00Z',
        amount: 1500,
        freq: 'weekly',
        freeAtStart: 1500,
      );

      final tSpend = Transaction(
        id: 'tx_spend',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 1000,
        fee: 0,
        description: 'Supermarket',
        category: 'food',
        date: '2026-11-10T12:00:00Z',
        balanceAfter: 500,
        smsId: 's1',
      );

      final tRecv = Transaction(
        id: 'tx_recv',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 200,
        fee: 0,
        description: 'Salary bonus',
        category: 'income',
        date: '2026-11-10T13:00:00Z',
        balanceAfter: 700,
        smsId: 's2',
      );

      var state = FinanceState(
        accounts: [acc],
        transactions: [tSpend, tRecv],
        goals: [],
        budgets: [],
        equbs: [],
        incomeEvents: [ev],
        incomeFreq: 'weekly',
      );

      var safe = safeToSpend(state, now);
      expect(safe.free, 700.0);
      expect(safe.panel, isNotNull);
      expect(safe.panel!.used, 1000.0);
      expect(safe.panel!.max, 1700.0);
      expect(safe.panel!.extra, 200.0);

      // Now allocate 300 to a goal
      final goal = Goal(
        id: 'g_1',
        name: 'New Phone',
        targetAmount: 5000,
        allocatedAmount: 300,
        color: '#1F6E58',
        createdAt: '2026-11-10T14:00:00Z',
        withdrawn: false,
        withdrawnAmount: 0,
      );
      state = state.copyWith(goals: [goal]);

      safe = safeToSpend(state, now);
      expect(safe.free, 400.0);
      expect(safe.panel!.used, 1000.0);
      expect(safe.panel!.max, 1400.0);
    });

    test('Scenario 3: Meal 1,000, friend 500 linked as payback => Spent 500, income 0', () {
      final tMeal = Transaction(
        id: 'tx_meal',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 1000,
        fee: 0,
        description: 'Dinner with friend',
        category: 'food',
        date: '2026-10-01T19:00:00Z',
        balanceAfter: 4000,
        smsId: 'm1',
      );
      final tPayback = Transaction(
        id: 'tx_pb',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 500,
        fee: 0,
        description: 'From Friend',
        category: 'income',
        date: '2026-10-02T10:00:00Z',
        balanceAfter: 4500,
        smsId: 'm2',
        refundOf: 'tx_meal',
      );

      final stats = sumRange([tMeal, tPayback], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(stats.expense, 500.0);
      expect(stats.income, 0.0);
      expect(stats.categoryTotals['food'], 500.0);
    });

    test('Scenario 4: Lend 1,000 (a transfer), friend sends 600 back linked as payback => Spent 400, income 0', () {
      final tLend = Transaction(
        id: 'tx_lend',
        accountId: 'cbe_1111',
        type: 'transfer_out',
        amount: 1000,
        fee: 0,
        description: 'Sent to Friend',
        category: 'transfer',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 4000,
        smsId: 'l1',
      );
      final tBack = Transaction(
        id: 'tx_back',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 600,
        fee: 0,
        description: 'Received from Friend',
        category: 'income',
        date: '2026-10-05T12:00:00Z',
        balanceAfter: 4600,
        smsId: 'l2',
        refundOf: 'tx_lend',
      );

      final stats = sumRange([tLend, tBack], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(stats.expense, 400.0);
      expect(stats.income, 0.0);
      expect(stats.categoryTotals['transfer'], 400.0);
    });

    test('Scenario 5: Weekly equb 500 due Saturday, today Monday => Free already 500 lower', () {
      // Monday 10 Nov 2026, Saturday is 15 Nov 2026
      final monday = DateTime(2026, 11, 9, 10, 0, 0); // Monday
      final acc = Account(id: 'cbe_1111', name: 'CBE', bankId: 'cbe', kind: 'bank', balance: 2000, lastUpdated: '2026-11-09T10:00:00Z', color: '#4A6FA5');
      final eq = Equb(
        id: 'eq_1',
        name: 'Work Equb',
        amount: 500,
        frequency: 'weekly',
        members: 10,
        startDate: '2026-11-14', // Saturday
        paidCycles: [],
        color: '#1F6E58',
      );

      final state = FinanceState(
        accounts: [acc],
        transactions: [],
        goals: [],
        budgets: [],
        equbs: [eq],
        incomeFreq: 'weekly',
      );

      final safe = safeToSpend(state, monday);
      expect(safe.free, 1500.0);
      expect(safe.reserve, 500.0);
    });

    test('Scenario 6: CBE -> Telebirr 1,000 with 0.61 fee => only 0.61 counts as spending', () {
      final accCbe = Account(id: 'cbe_1111', name: 'CBE', bankId: 'cbe', kind: 'bank', balance: 5000, lastUpdated: '2026-10-01T12:00:00Z', color: '#4A6FA5');
      final accTb = Account(id: 'telebirr', name: 'Telebirr', bankId: 'telebirr', kind: 'wallet', balance: 2000, lastUpdated: '2026-10-01T12:05:00Z', color: '#1F6E58');

      final tOut = Transaction(
        id: 'tx_cbe',
        accountId: 'cbe_1111',
        type: 'transfer_out',
        amount: 1000,
        fee: 0.61,
        description: 'Sent to Telebirr',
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
        description: 'Received from CBE',
        category: 'income',
        date: '2026-10-01T12:03:00Z',
        balanceAfter: 3000,
        smsId: 'tb_1',
      );

      final state = convertToOwnTransfer(FinanceState(
        accounts: [accCbe, accTb],
        transactions: [tOut, tIn],
        goals: [],
        budgets: [],
        equbs: [],
      ), 'tx_cbe');

      final visTxs = visibleTransactions(state);
      expect(visTxs.length, 1); // merged half is hidden

      final stats = sumRange(visTxs, DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(stats.expense, 0.61);
      expect(stats.income, 0.0);
    });

    test('Dashboard panel builds from active period IN/OUT and updates when Own Transfer changes to Transfer', () {
      // Monday 14 Dec 2026
      final now = DateTime(2026, 12, 14, 8, 11, 0);
      final acc = Account(
        id: 'cbe_1111',
        name: 'CBE',
        bankId: 'cbe',
        kind: 'bank',
        balance: 503.32,
        lastUpdated: '2026-12-14T08:05:00Z',
        color: '#4A6FA5',
      );
      final tBiruk = Transaction(
        id: 'tx_biruk',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 20,
        fee: 1,
        counterparty: 'Biruk Kiros',
        description: 'Transport',
        category: 'transport',
        date: '2026-12-14T08:02:00Z',
        balanceAfter: 503.32,
        smsId: 's1',
      );
      final tOwn = Transaction(
        id: 'tx_own',
        accountId: 'cbe_1111',
        type: 'transfer_own',
        amount: 250,
        fee: 0,
        description: 'To own account ****3333',
        category: 'transfer_own',
        date: '2026-12-14T08:05:00Z',
        balanceAfter: 503.32,
        smsId: 's2',
        orig: OrigTx(type: 'transfer_out', category: 'transfer', description: 'To own account ****3333'),
      );

      final stateOwn = FinanceState(
        accounts: [acc],
        transactions: [tBiruk, tOwn],
        goals: [],
        budgets: [],
        equbs: [],
        incomeEvents: const [],
        incomeFreq: 'weekly',
      );

      final safe1 = safeToSpend(stateOwn, now, period: 'weekly');
      expect(safe1.panel, isNotNull);
      expect(safe1.free, closeTo(503.32, 0.001));
      expect(safe1.panel!.used, closeTo(21.0, 0.001));
      expect(safe1.panel!.extra, 0.0);
      expect(safe1.panel!.max, closeTo(524.32, 0.001));
      expect(safe1.panel!.start, closeTo(524.32, 0.001));
      expect(safe1.panel!.day, 1);
      expect(safe1.panel!.totalDays, 7);

      // Re-categorizing Own Transfer -> Transfer updates OUT and Dashboard together
      final stateTransfer = setTxCategory(stateOwn, 'tx_own', 'transfer');
      final safe2 = safeToSpend(stateTransfer, now, period: 'weekly');
      expect(safe2.free, closeTo(503.32, 0.001));
      expect(safe2.panel!.used, closeTo(271.0, 0.001));
      expect(safe2.panel!.extra, 0.0);
      expect(safe2.panel!.max, closeTo(774.32, 0.001));
      expect(safe2.panel!.start, closeTo(774.32, 0.001));
    });

    test('Dashboard panel reflects Ethiopian monthly calendar when ethiopian=true', () {
      // 2026-12-14 is Tahsas 5, 2019 EC (starts Dec 10, 2026 = Tahsas 1, 2019 EC, 30 days)
      final now = DateTime(2026, 12, 14, 10, 0, 0);
      final acc = Account(
        id: 'cbe_1111',
        name: 'CBE',
        bankId: 'cbe',
        kind: 'bank',
        balance: 1200,
        lastUpdated: '2026-12-14T10:00:00Z',
        color: '#4A6FA5',
      );
      final inTahsas = Transaction(
        id: 'tx_in_et',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 800,
        fee: 0,
        description: 'Freelance',
        category: 'income',
        date: '2026-12-11T12:00:00Z', // Tahsas 2, 2019
        balanceAfter: 1200,
        smsId: 'et1',
      );
      final beforeTahsas = Transaction(
        id: 'tx_before_et',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 300,
        fee: 0,
        description: 'Earlier',
        category: 'food',
        date: '2026-12-08T12:00:00Z', // Hidar 29, 2019 (in Gregorian Dec, NOT Tahsas!)
        balanceAfter: 400,
        smsId: 'et2',
      );

      final state = FinanceState(
        accounts: [acc],
        transactions: [beforeTahsas, inTahsas],
        goals: [],
        budgets: [],
        equbs: [],
      );

      final safeEt = safeToSpend(state, now, period: 'monthly', ethiopian: true);
      expect(safeEt.panel!.day, 5);
      expect(safeEt.panel!.totalDays, 30);
      expect(safeEt.panel!.extra, 800.0);
      expect(safeEt.panel!.used, 0.0);

      final safeGreg = safeToSpend(state, now, period: 'monthly', ethiopian: false);
      expect(safeGreg.panel!.day, 14);
      expect(safeGreg.panel!.totalDays, 31);
      expect(safeGreg.panel!.used, 300.0);
    });

    test('Pay 100 and get 150 payback => expense 0, income 50, net +50', () {
      final tPay = Transaction(
        id: 'tx_pay',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 100,
        fee: 0,
        description: 'Paid for friend',
        category: 'other',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 900,
        smsId: 'p1',
      );
      final tBack = Transaction(
        id: 'tx_back',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 150,
        fee: 0,
        description: 'Payback from friend',
        category: 'income',
        date: '2026-10-03T12:00:00Z',
        balanceAfter: 1050,
        smsId: 'p2',
        refundOf: 'tx_pay',
      );

      final stats = sumRange([tPay, tBack], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(stats.expense, 0.0);
      expect(stats.income, 50.0);
      expect(stats.net, 50.0);
    });

    test('Pay 100 with 5 fee and get 150 across two paybacks => expense 0, income 45', () {
      final tPay = Transaction(
        id: 'tx_pay',
        accountId: 'cbe_1111',
        type: 'transfer_out',
        amount: 100,
        fee: 5,
        description: 'Sent to friend',
        category: 'transfer',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 895,
        smsId: 'p1',
      );
      final tBack1 = Transaction(
        id: 'tx_b1',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 60,
        fee: 0,
        description: 'Part 1',
        category: 'income',
        date: '2026-10-02T12:00:00Z',
        balanceAfter: 955,
        smsId: 'p2',
        refundOf: 'tx_pay',
      );
      final tBack2 = Transaction(
        id: 'tx_b2',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 90,
        fee: 0,
        description: 'Part 2',
        category: 'income',
        date: '2026-10-09T12:00:00Z',
        balanceAfter: 1045,
        smsId: 'p3',
        refundOf: 'tx_pay',
      );

      final week1 = sumRange([tPay, tBack1, tBack2], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(week1.expense, 0.0);
      expect(week1.income, 0.0);

      final week2 = sumRange([tPay, tBack1, tBack2], DateTime(2026, 10, 8), DateTime(2026, 10, 15));
      expect(week2.expense, 0.0);
      expect(week2.income, 45.0);
    });

    test('Excluded income and expense transactions are skipped in stats, fees, budgets & cycle used', () {
      final acc = Account(
        id: 'cbe_1111',
        name: 'CBE',
        bankId: 'cbe',
        kind: 'bank',
        balance: 5000,
        lastUpdated: '2026-10-05T12:00:00Z',
        color: '#4A6FA5',
      );
      final countedIncome = Transaction(
        id: 'inc_ok',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 1000,
        fee: 0,
        description: 'Salary',
        category: 'income',
        date: '2026-10-02T10:00:00Z',
        balanceAfter: 5000,
        smsId: 'e1',
      );
      final excludedIncome = Transaction(
        id: 'inc_skip',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 2500,
        fee: 0,
        description: 'Ignored Bonus',
        category: 'income',
        date: '2026-10-02T12:00:00Z',
        balanceAfter: 7500,
        smsId: 'e2',
        excluded: true,
      );
      final countedSpend = Transaction(
        id: 'sp_ok',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 200,
        fee: 5,
        description: 'Dinner',
        category: 'food',
        date: '2026-10-03T12:00:00Z',
        balanceAfter: 4795,
        smsId: 'e3',
      );
      final excludedSpend = Transaction(
        id: 'sp_skip',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 600,
        fee: 10,
        description: 'Ignored Purchase',
        category: 'food',
        date: '2026-10-04T12:00:00Z',
        balanceAfter: 4185,
        smsId: 'e4',
        excluded: true,
      );

      final txs = [countedIncome, excludedIncome, countedSpend, excludedSpend];
      final from = DateTime(2026, 10, 1);
      final to = DateTime(2026, 10, 8);

      final stats = sumRange(txs, from, to);
      expect(stats.income, 1000.0);
      expect(stats.expense, 205.0);
      expect(stats.net, 795.0);
      expect(stats.txCount, 2);
      expect(stats.categoryTotals['food'], 205.0);

      final fees = feesIn(txs, from, to);
      expect(fees.total, 5.0);
      expect(fees.count, 1);

      final ev = IncomeEvent(
        id: 'ev_ex',
        at: '2026-10-01T08:00:00Z',
        amount: 1000,
        freq: 'weekly',
        freeAtStart: 5000,
      );
      final budget = Budget(
        id: 'b_food',
        category: 'food',
        amount: 500,
        period: 'weekly',
        rollover: false,
      );
      final state = FinanceState(
        accounts: [acc],
        transactions: txs,
        goals: [],
        budgets: [budget],
        equbs: [],
        incomeEvents: [ev],
        incomeFreq: 'weekly',
      );
      final safe = safeToSpend(state, DateTime(2026, 10, 4, 12, 0));
      expect(safe.panel!.used, 205.0);
      expect(safe.panel!.extra, 1000.0);

      final bUtil = budgetUtilization([budget], txs, DateTime(2026, 10, 4));
      expect(bUtil.first.spent, 205.0);
    });

    test('One income payback for multiple expenses (exact, partial, and excess)', () {
      final exp1 = Transaction(
        id: 'exp_1',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 300,
        fee: 0,
        description: 'Lunch',
        category: 'food',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 700,
        smsId: 'm1',
      );
      final exp2 = Transaction(
        id: 'exp_2',
        accountId: 'cbe_1111',
        type: 'transfer_out',
        amount: 200,
        fee: 5,
        description: 'Taxi',
        category: 'transport',
        date: '2026-10-02T12:00:00Z',
        balanceAfter: 495,
        smsId: 'm2',
      );

      // Exact match: 505 covers 300 + 205 => expense 0, income 0
      final exactBack = Transaction(
        id: 'inc_exact',
        accountId: 'cbe_1111',
        type: 'income',
        amount: 505,
        fee: 0,
        description: 'Friend settled both',
        category: 'income',
        date: '2026-10-03T12:00:00Z',
        balanceAfter: 1000,
        smsId: 'm3',
        refundTargets: ['exp_1', 'exp_2'],
      );
      final exactStats = sumRange([exp1, exp2, exactBack], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(exactStats.expense, 0.0);
      expect(exactStats.income, 0.0);
      expect(exactStats.net, 0.0);

      // Partial match: 400 covers 300 of exp1 and 100 of exp2 (105 left on transport)
      final partialBack = exactBack.copyWith(amount: 400);
      final partialStats = sumRange([exp1, exp2, partialBack], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(partialStats.expense, 105.0);
      expect(partialStats.income, 0.0);
      expect(partialStats.categoryTotals['food'], 0.0);
      expect(partialStats.categoryTotals['transport'], 105.0);

      // Overpayment: 650 covers 505 => expense 0, income 145
      final overBack = exactBack.copyWith(amount: 650);
      final overStats = sumRange([exp1, exp2, overBack], DateTime(2026, 10, 1), DateTime(2026, 10, 8));
      expect(overStats.expense, 0.0);
      expect(overStats.income, 145.0);
      expect(overStats.net, 145.0);
    });
  });
}
