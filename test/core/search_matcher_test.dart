import 'package:flutter_test/flutter_test.dart';
import 'package:script_utility/core/search/search_matcher.dart';

void main() {
  test('search matches fragments, multiple terms, and small typing errors', () {
    expect(SearchMatcher.matches('bench', 'BenchMate benchmark'), isTrue);
    expect(SearchMatcher.matches('msi v3', 'MSI Utility v3'), isTrue);
    expect(
      SearchMatcher.matches(
        'Mozilla.Firefox',
        'Firefox app_mozilla_firefox Mozilla.Firefox Browsers Mozilla',
      ),
      isTrue,
    );
    expect(
      SearchMatcher.matches('powre settings', 'Power Settings Explorer'),
      isTrue,
    );
    expect(
      SearchMatcher.matches('unrelated', 'Power Settings Explorer'),
      isFalse,
    );
  });

  test('search keeps non-Latin letters and folds accents', () {
    // Non-Latin names are searchable by typing them.
    expect(SearchMatcher.matches('привет', 'Привет мир'), isTrue);
    expect(SearchMatcher.matches('設定', '設定 メニュー'), isTrue);
    expect(SearchMatcher.matches('gà lót', 'Gà Lót Chuột'), isTrue);
    // Accents can be typed or not.
    expect(SearchMatcher.matches('cafe', 'Café'), isTrue);
    expect(SearchMatcher.matches('café', 'Cafe'), isTrue);
    expect(SearchMatcher.matches('cafe', 'Cafe\u0301'), isTrue);
    // Spaces and hyphens still act as word separators.
    expect(SearchMatcher.matches('well known', 'well-known tool'), isTrue);
    expect(SearchMatcher.matches('well-known', 'well known tool'), isTrue);
  });
}
