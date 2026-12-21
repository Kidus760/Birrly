/// Pure Dart category metadata without Flutter UI dependencies.
class CategoryMeta {
  final String key;
  final String label;
  final String color;

  const CategoryMeta({
    required this.key,
    required this.label,
    required this.color,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryMeta &&
          other.key == key &&
          other.label == label &&
          other.color == color);

  @override
  int get hashCode => Object.hash(key, label, color);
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
