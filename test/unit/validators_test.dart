import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/core/utils/validators.dart';

void main() {
  group('Validators Unit Tests', () {
    test('validateName handles empty and short names', () {
      expect(Validators.validateName(null), 'Full name is required.');
      expect(Validators.validateName(''), 'Full name is required.');
      expect(Validators.validateName('   '), 'Full name is required.');
      expect(
        Validators.validateName('A'),
        'Name must be at least 2 characters long.',
      );
      expect(Validators.validateName('Ali Khan'), isNull);
    });

    test('validateEmail validates email formats', () {
      expect(Validators.validateEmail(null), 'Email address is required.');
      expect(Validators.validateEmail(''), 'Email address is required.');
      expect(
        Validators.validateEmail('invalidemail'),
        'Please enter a valid email address.',
      );
      expect(
        Validators.validateEmail('test@domain'),
        'Please enter a valid email address.',
      );
      expect(Validators.validateEmail('user@brewora.com'), isNull);
    });

    test('validatePassword validates minimum length', () {
      expect(Validators.validatePassword(null), 'Password is required.');
      expect(Validators.validatePassword(''), 'Password is required.');
      expect(
        Validators.validatePassword('12345'),
        'Password must be at least 6 characters long.',
      );
      expect(Validators.validatePassword('123456'), isNull);
    });

    test('validateConfirmPassword checks password matching', () {
      expect(
        Validators.validateConfirmPassword(null, 'secret123'),
        'Please confirm your password.',
      );
      expect(
        Validators.validateConfirmPassword('', 'secret123'),
        'Please confirm your password.',
      );
      expect(
        Validators.validateConfirmPassword('wrongpass', 'secret123'),
        'Passwords do not match.',
      );
      expect(
        Validators.validateConfirmPassword('secret123', 'secret123'),
        isNull,
      );
    });
  });
}
