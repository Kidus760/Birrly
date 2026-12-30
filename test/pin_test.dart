import 'package:flutter_test/flutter_test.dart';
import 'package:birrly_domain/birrly_domain.dart';

void main() {
  group('PIN & Secret Word Scenarios', () {
    test('5 wrong PINs -> 30s pause, right PIN refused during it', () {
      var cfg = withPin(defaultLock, '1234');
      var now = 1000000;

      // 4 wrong attempts
      for (var i = 1; i <= 4; i++) {
        final r = tryPin(cfg, '0000', now);
        expect(r.ok, false);
        expect(r.waitSec, 0);
        expect(r.triesLeft, 5 - i);
        cfg = r.cfg;
      }

      // 5th wrong attempt triggers 30s pause
      final r5 = tryPin(cfg, '0000', now);
      expect(r5.ok, false);
      expect(r5.waitSec, 30);
      expect(r5.triesLeft, 0);
      cfg = r5.cfg;

      // Right PIN is refused during pause
      final rRightDuringPause = tryPin(cfg, '1234', now + 10000); // 10s in
      expect(rRightDuringPause.ok, false);
      expect(rRightDuringPause.waitSec, 20);

      // Right PIN succeeds after 30s pause expires
      final rAfterPause = tryPin(cfg, '1234', now + 31000);
      expect(rAfterPause.ok, true);
      expect(rAfterPause.waitSec, 0);
      expect(rAfterPause.triesLeft, 5);
    });

    test('Forgot PIN with secret word -> new PIN set, nothing erased', () {
      var cfg = withPin(defaultLock, '1234');
      cfg = withWord(cfg, 'Blue Moon');

      final now = 1000000;
      // Secret word is case and space insensitive
      final rWord = tryWord(cfg, '  blue   moon  ', now);
      expect(rWord.ok, true);

      // Reset PIN
      cfg = withPin(rWord.cfg, '9876');
      final rNewPin = tryPin(cfg, '9876', now);
      expect(rNewPin.ok, true);
    });
  });
}
