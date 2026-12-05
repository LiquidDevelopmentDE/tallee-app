import 'dart:math';

import 'package:rapidfuzz/rapidfuzz.dart';

/// Returns a fuzzy similarity score between [a] and [b] in the range 0–100.
///
/// Uses the best of the plain Levenshtein ratio, the token-sort ratio and the
/// token-set ratio (compared case-insensitively). These handle typos, word
/// order and matches inside longer texts such as descriptions.
double fuzzyScore(String a, String b) {
  if (a.isEmpty || b.isEmpty) return 0;

  final s1 = a.toLowerCase();
  final s2 = b.toLowerCase();

  return max(ratio(s1, s2), max(tokenSortRatio(s1, s2), tokenSetRatio(s1, s2)));
}
