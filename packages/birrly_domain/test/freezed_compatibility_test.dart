import 'dart:convert';

import 'package:birrly_domain/src/entities/category.dart';
import 'package:birrly_domain/src/entities/models.dart';
import 'package:test/test.dart';

void main() {
  Transaction transaction() => Transaction(
    id: 't',
    accountId: 'a',
    type: 'expense',
    amount: 12,
    fee: 1,
    description: 'Lunch',
    category: 'food',
    date: '2026-12-25',
    balanceAfter: 87,
    smsId: 's',
    note: 'note',
    pairedWith: 'pair',
    orig: const OrigTx(type: 'expense', category: 'food'),
    noPair: true,
    refundOf: 'old',
    refundTargets: ['new', 'new', '', 'old'],
    goalId: 'goal',
    merged: true,
    excluded: true,
  );

  test('generated category and simple entity copying and equality', () {
    const category = CategoryMeta(key: 'food', label: 'Food', color: '#fff');
    expect(category.copyWith(), category);
    expect(category.copyWith().hashCode, category.hashCode);
    expect(category.copyWith(label: 'Meals'), isNot(category));
    const original = OrigTx(
      type: 'expense',
      category: 'food',
      description: 'a',
    );
    expect(original.copyWith(description: null).description, isNull);
    expect(OrigTx.fromJson(original.toJson()), original);
    const income = IncomeEvent(
      id: 'i',
      at: 'now',
      amount: 1,
      freq: 'weekly',
      freeAtStart: 2,
    );
    expect(income.copyWith(), income);
    expect(income.copyWith(amount: 3), isNot(income));
    expect(IncomeEvent.fromJson(income.toJson()), income);
  });

  test('transaction JSON and deep equality survive round trip', () {
    final tx = transaction();
    final restored = Transaction.fromJson(
      jsonDecode(jsonEncode(tx.toJson())) as Map<String, dynamic>,
    );
    expect(restored, tx);
    expect(restored.hashCode, tx.hashCode);
    expect(tx.copyWith(amount: 13), isNot(tx));
    expect(tx.effectiveRefundTargets, ['new', 'old']);
    expect(tx.categoryMetaInfo, categoryMeta('food'));
  });

  test(
    'generated copyWith preserves omitted fields and clears explicit nulls',
    () {
      final tx = transaction();
      expect(tx.copyWith(), tx);
      final cleared = tx.copyWith(
        note: null,
        pairedWith: null,
        orig: null,
        noPair: null,
        refundOf: null,
        refundTargets: null,
        goalId: null,
        merged: null,
        excluded: null,
      );
      for (final key in [
        'note',
        'pairedWith',
        'orig',
        'noPair',
        'refundOf',
        'refundTargets',
        'goalId',
        'merged',
        'excluded',
      ]) {
        expect(cleared.toJson().containsKey(key), isFalse, reason: key);
      }
      expect(tx.copyWith(note: 'replacement').note, 'replacement');
      expect(
        tx.copyWith(refundTargets: []).toJson().containsKey('refundTargets'),
        isFalse,
      );
    },
  );

  test('transaction JSON defaults and legacy refund IDs are unchanged', () {
    final tx = Transaction.fromJson({
      'id': 't',
      'accountId': 'a',
      'type': 'expense',
      'amount': 1,
      'date': '2026-12-25',
      'refundTargets': [123, 'abc'],
    });
    expect(tx.fee, 0);
    expect(tx.balanceAfter, 0);
    expect(tx.description, '');
    expect(tx.category, 'other');
    expect(tx.smsId, '');
    expect(tx.refundTargets, ['123', 'abc']);
  });

  test('legacy account migration and copyWith remain compatible', () {
    for (final bank in ['cash', 'telebirr', 'cbe_birr', 'cbe']) {
      final a = Account.fromJson({
        'id': bank,
        'type': bank,
        'name': bank,
        'balance': 10,
        'lastUpdated': 'now',
        'lastFour': '1234',
      });
      expect(a.bankId, bank);
      expect(
        a.kind,
        bank == 'cash'
            ? 'cash'
            : bank == 'cbe'
            ? 'bank'
            : 'wallet',
      );
      expect(Account.fromJson(a.toJson()), a);
      expect(a.copyWith(lastFour: null).lastFour, isNull);
      expect(a.copyWith().hashCode, a.hashCode);
    }
  });

  test('goal and budget JSON defaults and clearing stay compatible', () {
    final goal = Goal.fromJson({
      'id': 'g',
      'name': 'Goal',
      'targetAmount': 10,
      'allocatedAmount': 2,
      'createdAt': 'now',
      'deadline': 'later',
    });
    expect(Goal.fromJson(goal.toJson()), goal);
    expect(goal.copyWith(), goal);
    expect(goal.copyWith(deadline: null).deadline, isNull);
    expect(goal.copyWith().hashCode, goal.hashCode);
    final budget = Budget.fromJson({
      'id': 'b',
      'category': 'food',
      'amount': 50,
    });
    expect(budget.period, 'monthly');
    expect(budget.rollover, isFalse);
    expect(Budget.fromJson(budget.toJson()), budget);
    expect(budget.copyWith().hashCode, budget.hashCode);
  });

  test(
    'Equb compares nested collections by value and clears nullable fields',
    () {
      final equb = Equb.fromJson({
        'id': 'e',
        'name': 'Office',
        'amount': 5,
        'members': 3,
        'startDate': 'now',
        'paidCycles': [0, 1],
        'paidAt': {'0': 'today', '1': 'tomorrow'},
        'payoutCycle': 2,
      });
      final reordered = equb.copyWith(paidAt: {'1': 'tomorrow', '0': 'today'});
      expect(reordered, equb);
      expect(reordered.hashCode, equb.hashCode);
      expect(equb.copyWith(paidAt: {'0': 'yesterday'}), isNot(equb));
      expect(equb.copyWith(), equb);
      expect(equb.copyWith(payoutCycle: null).payoutCycle, isNull);
      expect(Equb.fromJson(equb.toJson()), equb);
    },
  );

  test('FinanceState retains mutable fields, lists, and identity equality', () {
    final state = FinanceState.empty();
    state.theme = 'dark';
    state.transactions.add(transaction());
    state.processedSmsIds.add('s');
    state.transactions = [transaction().copyWith(amount: 20)];
    state.skipSig = 'signature';
    final copied = state.copyWith();
    expect(state.copyWith(skipSig: null).skipSig, isNull);
    expect(copied.skipSig, 'signature');
    expect(copied, isNot(state));
    expect(identical(copied.transactions, state.transactions), isTrue);
    final json = jsonDecode(jsonEncode(state.toJson())) as Map<String, dynamic>;
    expect(json['theme'], 'dark');
    expect((json['transactions'] as List).single['amount'], 20);
    expect(json['processedSmsIds'], ['s']);
    final restored = FinanceState.fromJson(json);
    expect(restored.toJson(), state.toJson());
    expect(restored.transactions.single, state.transactions.single);
    expect(
      state.toJson()['transactions'],
      everyElement(isA<Map<String, dynamic>>()),
    );
  });

  test(
    'generated codecs preserve omitted fields and explicit legacy overrides',
    () {
      final account = Account.fromJson({
        'id': 'cash',
        'type': 'cash',
        'bankId': 'custom',
        'kind': 'wallet',
        'name': 'Custom',
        'balance': 0,
        'lastUpdated': 'now',
      });
      expect(account.bankId, 'custom');
      expect(account.kind, 'wallet');
      expect(account.color, '#4A6FA5');
      expect(account.toJson().containsKey('lastFour'), isFalse);
      final equb = Equb.fromJson({
        'id': 'e',
        'name': 'Office',
        'amount': 5,
        'members': 3,
        'startDate': 'now',
      });
      expect(equb.paidCycles, isEmpty);
      expect(equb.frequency, 'weekly');
      expect(equb.color, '#D99B26');
      final state = FinanceState.fromJson({
        'accounts': [account.toJson()],
        'transactions': [],
        'goals': [],
        'budgets': [],
        'equbs': [equb.toJson()],
      });
      expect(state.accounts.single, account);
      expect(state.equbs.single, equb);
      expect(state.theme, 'light');
      expect(state.uiVersion, 2);
      expect(state.toJson().containsKey('skipSig'), isFalse);
      expect(state.toJson().containsKey('lastSyncDate'), isFalse);
    },
  );
}
