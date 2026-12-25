# Domain model generation

Category and finance models use Freezed factory declarations. Freezed generates
fields, constructors, copying, equality and string representations;
json_serializable generates finance model JSON codecs.

After changing declarations or annotations, run from this directory:

```sh
dart pub get
dart run build_runner build
dart test test/freezed_compatibility_test.dart
```

Include both `lib/src/entities/*.freezed.dart` and `*.g.dart` in model commits.
Do not edit generated files by hand. The source declarations and category
constants in `category.dart` are still required.

## Copying API migration

All models now use generated `copyWith`. Omit a field to keep its value; pass
null to clear a nullable field. The old `clearX` flags have been removed:

```dart
final cleared = transaction.copyWith(note: null, refundTargets: null);
final noDeadline = goal.copyWith(deadline: null);
final noPayout = equb.copyWith(payoutCycle: null);
```

Replace `clearNote`, `clearPairedWith`, `clearOrig`, `clearNoPair`,
`clearRefundOf`, `clearRefundTargets`, `clearGoalId`, `clearMerged`,
`clearExcluded`, `clearDeadline`, and `clearPayoutCycle` with their corresponding
nullable field arguments. For conditional clearing, use
`note: shouldClear ? null : transaction.note`. Callers that previously passed
null expecting to preserve a field must now omit that argument or explicitly
fall back to the current value. Coordinate these changes with callers on other
branches before merging.

## Preserved behavior

JSON defaults and omission of null values remain configured through annotations
and `build.yaml`. Small adapters retain legacy account migration, coercion of
refund IDs to strings, and omission of empty refund target lists. The refund
link getter and category metadata are domain rules, so they remain handwritten.
`FinanceState.fromJson` reads the current schema; legacy state migrations still
belong in `normalizeState`.

`FinanceState` uses `@unfreezed` to retain mutable fields, shallow copying and
identity equality. Existing transaction and Equb collections remain mutable.
This does not convert application state to deep immutability.

Focused tests import the entity libraries directly. The full suite still needs
the missing domain logic and app localization modules referenced by the package
exports and integration tests.
