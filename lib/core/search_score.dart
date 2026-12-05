import 'dart:math';

import 'package:rapidfuzz/rapidfuzz.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/enums.dart';

/// Numeric scores for the deterministic match types.
///
/// They are all above the 0–100 range of the fuzzy fallback so that correctly
/// typed matches always rank above fuzzy ones.
const double _exactScore = 500;
const double _prefixScore = 400;
const double _wordPrefixScore = 300;
const double _containsScore = 200;

/// A single search match with its kind and sortable score.
class SearchHit {
  final SearchHitType type;
  final double score;

  const SearchHit(this.type, this.score);
}

/// Returns a fuzzy similarity score between [a] and [b] in the range 0–100.
///
/// Uses the best of the plain Levenshtein ratio, the token-sort ratio and the
/// token-set ratio (compared case-insensitively). These handle typos, word
/// order and matches inside longer texts such as descriptions.
double _fuzzyScore(String a, String b) {
  if (a.isEmpty || b.isEmpty) return 0;

  final s1 = a.toLowerCase();
  final s2 = b.toLowerCase();

  return max(ratio(s1, s2), max(tokenSortRatio(s1, s2), tokenSetRatio(s1, s2)));
}

/// Matches [query] against [field].
///
/// A correctly typed query (case-insensitive) always matches, independent of
/// its fuzzy score: exact, prefix, word prefix or substring. Only if none of
/// those apply, a fuzzy score is used as a fallback for typos.
SearchHit? matchField(String field, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return null;

  final f = field.toLowerCase();

  if (f == q) return const SearchHit(SearchHitType.exact, _exactScore);
  if (f.startsWith(q)) {
    return const SearchHit(SearchHitType.prefix, _prefixScore);
  }
  if (f.split(RegExp(r'\s+')).any((word) => word.startsWith(q))) {
    return const SearchHit(SearchHitType.wordPrefix, _wordPrefixScore);
  }
  if (f.contains(q)) {
    return const SearchHit(SearchHitType.contains, _containsScore);
  }

  final score = _fuzzyScore(f, q);
  if (score >= FUZZY_SEARCH_THRESHOLD) {
    return SearchHit(SearchHitType.fuzzy, score);
  }
  return null;
}

/// Returns the sortable match score of [query] against [field], or 0 if the
/// field does not match.
double searchScore(String field, String query) =>
    matchField(field, query)?.score ?? 0;
