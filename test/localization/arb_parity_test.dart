import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _messages(String locale) {
  final file = File('lib/l10n/app_$locale.arb');
  return (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)
    ..removeWhere((key, _) => key.startsWith('@'));
}

final _argument = RegExp(
  r'\{\s*(\w+)\s*(\}|,\s*(?:plural|select|selectordinal)\s*,)',
);

Set<String> _placeholders(String message) {
  final names = <String>{};
  final inOptions = <bool>[];
  for (var i = 0; i < message.length; i++) {
    if (message[i] == '{') {
      // In "one {file}", file is text. Only braces inside that branch
      // can introduce another argument, e.g. "other {{count} files}".
      final isBranch = inOptions.isNotEmpty && inOptions.last;
      final match = isBranch ? null : _argument.matchAsPrefix(message, i);
      if (match != null) names.add(match[1]!);
      inOptions.add(match != null && match[2] != '}');
    } else if (message[i] == '}' && inOptions.isNotEmpty) {
      inOptions.removeLast();
    }
  }
  return names;
}

void main() {
  test(
    'plural and select arguments include nested placeholders, not branch text',
    () {
      expect(
        _placeholders(
          '{kind, select, photo {Photo} other {'
          '{count, plural, one {File} other {{count} files by {owner}}}}}',
        ),
        {'kind', 'count', 'owner'},
      );
    },
  );

  for (final locale in ['de', 'es', 'fr', 'it', 'ru', 'zh']) {
    test('$locale has the same messages and placeholders as English', () {
      final english = _messages('en');
      final translated = _messages(locale);
      final expected = english.keys.toSet();
      final actual = translated.keys.toSet();

      expect(
        expected.difference(actual),
        isEmpty,
        reason: '$locale missing keys',
      );
      expect(
        actual.difference(expected),
        isEmpty,
        reason: '$locale extra keys',
      );
      for (final key in expected) {
        final value = translated[key];
        expect(
          value,
          isA<String>().having(
            (text) => text.trim(),
            'trimmed text',
            isNotEmpty,
          ),
          reason: '$locale.$key',
        );
        expect(
          _placeholders(value as String),
          _placeholders(english[key] as String),
          reason: '$locale.$key',
        );
      }
    });
  }
}
