import 'package:birrly_domain/birrly_domain.dart';
import 'package:test/test.dart';

void main() {
  group('birrly_domain pure Dart package', () {
    test('Entities implement value equality and hashCode', () {
      final txA = Transaction(
        id: 't1',
        accountId: 'cbe_1111',
        type: 'expense',
        amount: 200.0,
        fee: 2.0,
        description: 'Lunch',
        category: 'food',
        date: '2026-10-01T12:00:00Z',
        balanceAfter: 800.0,
        smsId: 's1',
        refundTargets: const ['a', 'b'],
      );
      final txB = txA.copyWith();
      expect(txA, equals(txB));
      expect(txA.hashCode, equals(txB.hashCode));
      expect(txA == txA.copyWith(amount: 201.0), isFalse);
    });

    test('Sealed AsyncViewState covers Initial, Loading, Empty, Data, Error', () {
      const AsyncViewState<int> s1 = InitialState();
      const AsyncViewState<int> s2 = LoadingState();
      const AsyncViewState<int> s3 = EmptyState();
      const AsyncViewState<int> s4 = DataState(42);
      const AsyncViewState<int> s5 = ErrorState('network error');

      String describe(AsyncViewState<int> state) => switch (state) {
            InitialState() => 'initial',
            LoadingState() => 'loading',
            EmptyState() => 'empty',
            DataState(:final data) => 'data:$data',
            ErrorState(:final message) => 'error:$message',
          };

      expect(describe(s1), 'initial');
      expect(describe(s2), 'loading');
      expect(describe(s3), 'empty');
      expect(describe(s4), 'data:42');
      expect(describe(s5), 'error:network error');
    });
  });
}
