import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';

/// Pure Dart category metadata without Flutter UI dependencies.
@freezed
abstract class CategoryMeta with _$CategoryMeta {
  const factory CategoryMeta({
    required String key,
    required String label,
    required String color,
  }) = _CategoryMeta;
}

const List<CategoryMeta> kCategoryMetas = [
  CategoryMeta(key: 'income', label: 'Income', color: '#1F6E58'),
  CategoryMeta(key: 'transfer', label: 'Transfer', color: '#4A6FA5'),
  CategoryMeta(key: 'transfer_own', label: 'Own Transfer', color: '#8E8B82'),
  CategoryMeta(key: 'telecom', label: 'Telecom', color: '#7A64A0'),
  CategoryMeta(key: 'food', label: 'Food', color: '#7D8B3A'),
  CategoryMeta(key: 'transport', label: 'Transport', color: '#3B8C9B'),
  CategoryMeta(key: 'shopping', label: 'Shopping', color: '#C08457'),
  CategoryMeta(key: 'bills', label: 'Bills', color: '#6F7F8F'),
  CategoryMeta(key: 'health', label: 'Health', color: '#A14A5C'),
  CategoryMeta(key: 'other', label: 'Other', color: '#B8B5AB'),
];

CategoryMeta categoryMeta(String key) {
  for (final c in kCategoryMetas) {
    if (c.key == key) return c;
  }
  return kCategoryMetas.last;
}

const List<String> kBudgetCategories = [
  'food',
  'transport',
  'shopping',
  'bills',
  'telecom',
  'health',
  'transfer',
  'other',
];

const List<String> kIncomingOnly = ['income'];
const List<String> kOutgoingOnly = ['transfer'];

const List<String> kGoalColors = [
  '#1F6E58',
  '#4A6FA5',
  '#7A64A0',
  '#D99B26',
  '#B0627A',
  '#C08457',
];
