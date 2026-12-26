import 'package:flutter_test/flutter_test.dart';
import 'package:zpayr/models/bank_account.dart';
import 'package:zpayr/services/amount_parser.dart';
import 'package:zpayr/services/epc_qr_builder.dart';
import 'package:zpayr/services/iban_validator.dart';

void main() {
  group('AmountParser', () {
    const accepted = {
      '5': 5.0,
      '1234,5': 1234.5,
      '1234.56': 1234.56,
      '1.234,50': 1234.5,
      '1,234.50': 1234.5,
      '1.234.567': 1234567.0,
      '1.234.567,89': 1234567.89,
    };
    accepted.forEach((raw, value) {
      test('reads "$raw" as $value', () => expect(AmountParser.parse(raw), value));
    });

    // "1.234" used to become EUR 1.23.
    for (final raw in ['1.234', '1,234', '0.001', '1.2.3', '1.23,45', '12,', ',', '']) {
      test('rejects "$raw" instead of guessing', () => expect(AmountParser.parse(raw), isNull));
    }
  });

  group('IbanValidator', () {
    test('accepts a known-valid IBAN', () {
      expect(IbanValidator.isValid('DE89370400440532013000'), isTrue);
    });

    test('rejects a tampered checksum', () {
      expect(IbanValidator.isValid('DE00370400440532013000'), isFalse);
    });

    test('accepts an IBAN with spaces', () {
      expect(IbanValidator.isValid('DE89 3704 0044 0532 0130 00'), isTrue);
    });

    test('rejects valid checksums from outside SEPA', () {
      expect(IbanValidator.isValid('AE070331234567890123456'), isFalse);
      expect(IbanValidator.isValid('BR1800360305000010009795493C1'), isFalse);
    });

    test('accepts SEPA IBANs of different lengths', () {
      for (final iban in [
        'AT611904300234573201',
        'ES9121000418450200051332',
        'IE29AIBK93115212345678',
        'GB82WEST12345698765432',
        'CH9300762011623852957',
      ]) {
        expect(IbanValidator.isValid(iban), isTrue, reason: iban);
      }
    });

    test('formats for display in 4-character groups', () {
      expect(
        IbanValidator.formatForDisplay('de89370400440532013000'),
        'DE89 3704 0044 0532 0130 00',
      );
    });
  });

  group('EpcQrBuilder', () {
    const account = BankAccount(
      holderName: 'Jordan Rivera',
      iban: 'DE89370400440532013000',
      bic: 'COBADEFFXXX',
    );

    test('builds a spec-shaped BCD payload', () {
      final payload = EpcQrBuilder.build(account: account, amount: 12.5, reference: 'Invoice #42');
      final lines = payload.split('\n');

      expect(lines[0], 'BCD');
      expect(lines[1], '002');
      expect(lines[2], '1');
      expect(lines[3], 'SCT');
      expect(lines[4], 'COBADEFFXXX');
      expect(lines[5], 'Jordan Rivera');
      expect(lines[6], 'DE89370400440532013000');
      expect(lines[7], 'EUR12.50');
      expect(lines[8], ''); // purpose code, unused
      expect(lines[9], ''); // structured reference, unused
      expect(lines[10], 'Invoice #42');
    });

    test('omits a trailing empty reference line entirely', () {
      final payload = EpcQrBuilder.build(account: account, amount: 5, reference: '');
      final lines = payload.split('\n');
      expect(lines.last, 'EUR5.00');
    });

    test('keeps an empty BIC line when the BIC is blank', () {
      const noBic = BankAccount(holderName: 'Jordan Rivera', iban: 'DE89370400440532013000');
      final payload = EpcQrBuilder.build(account: noBic, amount: 5, reference: 'x');
      final lines = payload.split('\n');
      expect(lines[4], ''); // BIC still occupies its position, just empty
      expect(lines[5], 'Jordan Rivera');
    });

    test('rejects an invalid IBAN', () {
      const bad = BankAccount(holderName: 'Jordan Rivera', iban: 'DE00370400440532013000');
      expect(
        () => EpcQrBuilder.build(account: bad, amount: 5, reference: ''),
        throwsArgumentError,
      );
    });

    test('a line break in a value never spills into another field', () {
      final payload = EpcQrBuilder.build(
        account: account.copyWith(holderName: 'Jordan\nRivera'),
        amount: 5,
        reference: 'line 1\r\nline 2',
      );
      final lines = payload.split('\n');
      expect(lines, hasLength(11));
      expect(lines[5], 'Jordan Rivera');
      expect(lines[10], 'line 1 line 2');
    });

    test('rejects amounts that would round to EUR 0.00', () {
      expect(
        () => EpcQrBuilder.build(account: account, amount: 0.001, reference: ''),
        throwsArgumentError,
      );
    });

    test('rejects a zero or negative amount', () {
      expect(
        () => EpcQrBuilder.build(account: account, amount: 0, reference: ''),
        throwsArgumentError,
      );
    });
  });
}
