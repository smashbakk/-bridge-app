import 'package:bridge/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.email', () {
    test('rejects empty input', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email(null), isNotNull);
    });

    test('rejects malformed addresses', () {
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('missing@domain'), isNotNull);
    });

    test('accepts well-formed addresses', () {
      expect(Validators.email('jordan@example.com'), isNull);
      expect(Validators.email('  jordan@example.com  '), isNull);
    });
  });

  group('Validators.password', () {
    test('rejects empty and short passwords', () {
      expect(Validators.password(''), isNotNull);
      expect(Validators.password('short'), isNotNull);
    });

    test('accepts passwords meeting the minimum length', () {
      expect(Validators.password('longenough123'), isNull);
    });
  });

  group('Validators.confirmPassword', () {
    test('rejects mismatched confirmation', () {
      final validator = Validators.confirmPassword(() => 'password123');
      expect(validator('different'), isNotNull);
    });

    test('accepts matching confirmation', () {
      final validator = Validators.confirmPassword(() => 'password123');
      expect(validator('password123'), isNull);
    });
  });

  group('Validators.name', () {
    test('rejects empty/whitespace-only names', () {
      expect(Validators.name(''), isNotNull);
      expect(Validators.name('   '), isNotNull);
    });

    test('accepts a non-empty name', () {
      expect(Validators.name('Jordan'), isNull);
    });
  });
}
