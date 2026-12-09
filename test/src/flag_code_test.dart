import 'package:country_flags/country_flags.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FlagCode.fromCountryCode', () {
    test('returns a String for a valid country code', () {
      expect(FlagCode.fromCountryCode('US'), isA<String>());
    });

    test('accepts lowercase two-letter codes', () {
      expect(FlagCode.fromCountryCode('us'), 'us');
    });

    test('accepts lowercase three-letter codes', () {
      expect(FlagCode.fromCountryCode('usa'), 'us');
    });

    test('returns null for an invalid country code', () {
      expect(FlagCode.fromCountryCode('ZZ'), isNull);
    });

    test('maps exceptionally reserved codes that have a flag', () {
      expect(FlagCode.fromCountryCode('AC'), 'sh-ac');
      expect(FlagCode.fromCountryCode('CP'), 'cp');
      expect(FlagCode.fromCountryCode('DG'), 'dg');
      expect(FlagCode.fromCountryCode('EU'), 'eu');
      expect(FlagCode.fromCountryCode('IC'), 'ic');
      expect(FlagCode.fromCountryCode('TA'), 'sh-ta');
      expect(FlagCode.fromCountryCode('UN'), 'un');
    });

    test('maps subdivision codes that have a flag', () {
      expect(FlagCode.fromCountryCode('SH-AC'), 'sh-ac');
      expect(FlagCode.fromCountryCode('SH-HL'), 'sh-hl');
      expect(FlagCode.fromCountryCode('SH-TA'), 'sh-ta');
      expect(FlagCode.fromCountryCode('BQ-BO'), 'bq-bo');
      expect(FlagCode.fromCountryCode('BQ-SE'), 'bq-se');
      expect(FlagCode.fromCountryCode('ES-CN'), 'ic');
      expect(FlagCode.fromCountryCode('ES-CT'), 'es-ct');
      expect(FlagCode.fromCountryCode('es-ga'), 'es-ga');
      expect(FlagCode.fromCountryCode('ES-PV'), 'es-pv');
      expect(FlagCode.fromCountryCode('IQ-KR'), 'iq-kr');
      expect(FlagCode.fromCountryCode('PT-20'), 'pt-20');
      expect(FlagCode.fromCountryCode('PT-30'), 'pt-30');
    });
  });

  group('FlagCode.fromLanguageCode', () {
    test('returns a String for a valid language code', () {
      expect(FlagCode.fromLanguageCode('en'), isA<String>());
    });

    test('accepts uppercase codes', () {
      expect(FlagCode.fromLanguageCode('EN'), 'gb');
    });

    test('returns null for an invalid language code', () {
      expect(FlagCode.fromLanguageCode('zz'), isNull);
    });
  });
  group('FlagCode.fromCurrencyCode', () {
    test('returns a String for a valid currency code', () {
      expect(FlagCode.fromCurrencyCode('SYP'), isA<String>());
    });

    test('accepts lowercase codes', () {
      expect(FlagCode.fromCurrencyCode('syp'), 'sy');
    });

    test('returns null for an invalid currency code', () {
      expect(FlagCode.fromCurrencyCode('zz'), isNull);
    });
  });
}
