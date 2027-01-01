class SearchMatcher {
  const SearchMatcher._();

  static bool matches(String query, String text) {
    final needle = _normalize(query);
    final haystack = _normalize(text);
    if (needle.isEmpty || haystack.contains(needle)) return needle.isNotEmpty;

    final words = haystack.split(' ').where((word) => word.isNotEmpty).toList();
    return needle
        .split(' ')
        .where((term) => term.isNotEmpty)
        .every(
          (term) => words.any(
            (word) =>
                word.startsWith(term) ||
                term.startsWith(word) ||
                _distance(term, word) <= (term.length >= 5 ? 2 : 1),
          ),
        );
  }

  // Keep Unicode letters and numbers so non-Latin names stay searchable,
  // fold common Latin accents so 'cafe' still matches 'café', and treat
  // everything else (spaces, hyphens, punctuation) as a word separator.
  static String _normalize(String value) {
    final folded = StringBuffer();
    for (final rune in value.toLowerCase().runes) {
      if (rune >= 0x0300 && rune <= 0x036f) continue; // combining marks
      folded.write(_accentFold[String.fromCharCode(rune)] ??
          String.fromCharCode(rune));
    }
    return folded
        .toString()
        .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
        .trim();
  }

  static const _accentFold = <String, String>{
    'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', 'ā': 'a',
    'ă': 'a', 'ą': 'a', 'ǎ': 'a', 'ȁ': 'a', 'ȃ': 'a', 'ạ': 'a', 'ả': 'a',
    'ấ': 'a', 'ầ': 'a', 'ẩ': 'a', 'ẫ': 'a', 'ậ': 'a', 'ắ': 'a', 'ằ': 'a',
    'ẳ': 'a', 'ẵ': 'a', 'ặ': 'a', 'æ': 'ae',
    'ç': 'c', 'ć': 'c', 'ĉ': 'c', 'ċ': 'c', 'č': 'c',
    'ď': 'd', 'đ': 'd', 'ð': 'd',
    'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e', 'ē': 'e', 'ĕ': 'e', 'ė': 'e',
    'ę': 'e', 'ě': 'e', 'ȅ': 'e', 'ȇ': 'e', 'ẹ': 'e', 'ẻ': 'e', 'ẽ': 'e',
    'ế': 'e', 'ề': 'e', 'ể': 'e', 'ễ': 'e', 'ệ': 'e',
    'ĝ': 'g', 'ğ': 'g', 'ġ': 'g', 'ģ': 'g',
    'ĥ': 'h', 'ħ': 'h',
    'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i', 'ĩ': 'i', 'ī': 'i', 'ĭ': 'i',
    'į': 'i', 'ı': 'i', 'ị': 'i', 'ỉ': 'i',
    'ĵ': 'j',
    'ķ': 'k',
    'ĺ': 'l', 'ļ': 'l', 'ľ': 'l', 'ŀ': 'l', 'ł': 'l',
    'ñ': 'n', 'ń': 'n', 'ņ': 'n', 'ň': 'n',
    'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'ø': 'o', 'ō': 'o',
    'ŏ': 'o', 'ő': 'o', 'ǒ': 'o', 'ȍ': 'o', 'ȏ': 'o', 'ọ': 'o', 'ỏ': 'o',
    'ố': 'o', 'ồ': 'o', 'ổ': 'o', 'ỗ': 'o', 'ộ': 'o', 'ớ': 'o', 'ờ': 'o',
    'ở': 'o', 'ỡ': 'o', 'ợ': 'o', 'ơ': 'o', 'œ': 'oe',
    'ŕ': 'r', 'ŗ': 'r', 'ř': 'r',
    'ś': 's', 'ŝ': 's', 'ş': 's', 'š': 's', 'ș': 's', 'ß': 'ss',
    'ţ': 't', 'ť': 't', 'ŧ': 't', 'ț': 't',
    'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u', 'ũ': 'u', 'ū': 'u', 'ŭ': 'u',
    'ů': 'u', 'ű': 'u', 'ų': 'u', 'ǔ': 'u', 'ȕ': 'u', 'ȗ': 'u', 'ụ': 'u',
    'ủ': 'u', 'ứ': 'u', 'ừ': 'u', 'ử': 'u', 'ữ': 'u', 'ự': 'u', 'ư': 'u',
    'ý': 'y', 'ÿ': 'y', 'ŷ': 'y', 'ỳ': 'y', 'ỵ': 'y', 'ỷ': 'y', 'ỹ': 'y',
    'ź': 'z', 'ż': 'z', 'ž': 'z',
    'þ': 'th',
  };

  static int _distance(String left, String right) {
    if (left == right) return 0;
    if (left.isEmpty) return right.length;
    if (right.isEmpty) return left.length;
    final previous = List<int>.generate(right.length + 1, (index) => index);
    for (var row = 1; row <= left.length; row++) {
      var diagonal = previous[0];
      previous[0] = row;
      for (var column = 1; column <= right.length; column++) {
        final above = previous[column];
        previous[column] = <int>[
          above + 1,
          previous[column - 1] + 1,
          diagonal +
              (left.codeUnitAt(row - 1) == right.codeUnitAt(column - 1)
                  ? 0
                  : 1),
        ].reduce((a, b) => a < b ? a : b);
        diagonal = above;
      }
    }
    return previous.last;
  }
}
