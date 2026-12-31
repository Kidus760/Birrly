import '../entities/category.dart';
import '../entities/models.dart';

String suggestCategory(
  String? counterparty,
  String fallback,
  List<Transaction> history, [
  String? type,
]) {
  if (counterparty == null || counterparty.trim().isEmpty || fallback == 'transfer_own') {
    return fallback;
  }
  String? dirOf(String t) => t == 'income' ? 'in' : t == 'transfer_own' ? null : 'out';
  final dir = type != null ? dirOf(type) : null;
  final key = counterparty.trim().toLowerCase();
  final counts = <String, int>{};
  for (final t in history) {
    if (t.counterparty?.trim().toLowerCase() != key) continue;
    if (dir != null && dirOf(t.type) != dir) continue;
    if (dir == 'out' && kIncomingOnly.contains(t.category)) continue;
    if (dir == 'in' && kOutgoingOnly.contains(t.category)) continue;
    counts[t.category] = (counts[t.category] ?? 0) + 1;
  }
  var bestCat = fallback;
  var bestCount = 0;
  for (final entry in counts.entries) {
    if (entry.value > bestCount) {
      bestCount = entry.value;
      bestCat = entry.key;
    }
  }
  return bestCat;
}
