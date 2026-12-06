/// Internal tests for path utilities.
library;

import 'package:dapper/src/utils/path_utils.dart';
import 'package:test/test.dart';

void main() {
  group('basename', () {
    test('returns the last segment', () {
      expect(basename('docs/guide/README.md'), 'README.md');
    });

    test('returns the path itself when it has no separator', () {
      expect(basename('README.md'), 'README.md');
    });

    test('ignores a trailing separator', () {
      expect(basename('docs/guide/'), 'guide');
    });
  });
}
