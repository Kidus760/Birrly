import 'dart:convert';
import 'dart:math' as math;
import 'package:crypto/crypto.dart';

class LockCfg {
  LockCfg({
    this.hash,
    this.salt,
    this.wordHash,
    this.wordSalt,
    this.delayMs = 60000,
    this.fails = 0,
    this.lockedUntil = 0,
    this.wordFails = 0,
    this.wordLockedUntil = 0,
  });

  final String? hash;
  final String? salt;
  final String? wordHash;
  final String? wordSalt;
  final int delayMs;
  final int fails;
  final int lockedUntil;
  final int wordFails;
  final int wordLockedUntil;

  LockCfg copyWith({
    String? hash,
    String? salt,
    String? wordHash,
    String? wordSalt,
    int? delayMs,
    int? fails,
    int? lockedUntil,
    int? wordFails,
    int? wordLockedUntil,
    bool clearHash = false,
    bool clearSalt = false,
    bool clearWordHash = false,
    bool clearWordSalt = false,
  }) {
    return LockCfg(
      hash: clearHash ? null : (hash ?? this.hash),
      salt: clearSalt ? null : (salt ?? this.salt),
      wordHash: clearWordHash ? null : (wordHash ?? this.wordHash),
      wordSalt: clearWordSalt ? null : (wordSalt ?? this.wordSalt),
      delayMs: delayMs ?? this.delayMs,
      fails: fails ?? this.fails,
      lockedUntil: lockedUntil ?? this.lockedUntil,
      wordFails: wordFails ?? this.wordFails,
      wordLockedUntil: wordLockedUntil ?? this.wordLockedUntil,
    );
  }

  Map<String, dynamic> toJson() => {
        if (hash != null) 'hash': hash,
        if (salt != null) 'salt': salt,
        if (wordHash != null) 'wordHash': wordHash,
        if (wordSalt != null) 'wordSalt': wordSalt,
        'delayMs': delayMs,
        'fails': fails,
        'lockedUntil': lockedUntil,
        'wordFails': wordFails,
        'wordLockedUntil': wordLockedUntil,
      };

  factory LockCfg.fromJson(Map<String, dynamic> j) => LockCfg(
        hash: j['hash'] as String?,
        salt: j['salt'] as String?,
        wordHash: j['wordHash'] as String?,
        wordSalt: j['wordSalt'] as String?,
        delayMs: (j['delayMs'] as num?)?.toInt() ?? 60000,
        fails: (j['fails'] as num?)?.toInt() ?? 0,
        lockedUntil: (j['lockedUntil'] as num?)?.toInt() ?? 0,
        wordFails: (j['wordFails'] as num?)?.toInt() ?? 0,
        wordLockedUntil: (j['wordLockedUntil'] as num?)?.toInt() ?? 0,
      );
}

final defaultLock = LockCfg();

const int kPinRounds = 3000;

bool isValidPin(String p) => RegExp(r'^\d{4}$').hasMatch(p);

String normalizeWord(String w) => w.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

bool isValidWord(String w) => normalizeWord(w).length >= 4;

String hashPin(String pin, String salt) {
  var h = '$salt:$pin';
  for (var i = 0; i < kPinRounds; i++) {
    h = sha256.convert(utf8.encode(h + salt)).toString();
  }
  return h;
}

String hashWord(String word, String salt) => hashPin('word|${normalizeWord(word)}', salt);

String newSalt() {
  final rng = math.Random.secure();
  return List.generate(16, (_) => rng.nextInt(16).toRadixString(16)).join();
}

LockCfg withPin(LockCfg cfg, String pin) {
  final salt = newSalt();
  return cfg.copyWith(
    salt: salt,
    hash: hashPin(pin, salt),
    fails: 0,
    lockedUntil: 0,
  );
}

LockCfg withWord(LockCfg cfg, String word) {
  final wordSalt = newSalt();
  return cfg.copyWith(
    wordSalt: wordSalt,
    wordHash: hashWord(word, wordSalt),
    wordFails: 0,
    wordLockedUntil: 0,
  );
}

int secondsLeft(int until, int now) => math.max(0, ((until - now) / 1000).ceil());

int pauseUntil(int fails, int now) {
  if (fails >= 5) {
    final pauseSec = math.min(900, (30 * math.pow(2, math.min(fails - 5, 5))).round());
    return now + pauseSec * 1000;
  }
  return 0;
}

class PinResult {
  PinResult({
    required this.ok,
    required this.cfg,
    required this.waitSec,
    required this.triesLeft,
  });

  final bool ok;
  final LockCfg cfg;
  final int waitSec;
  final int triesLeft;
}

PinResult tryPin(LockCfg cfg, String pin, int now) {
  if (cfg.hash == null || cfg.salt == null) {
    return PinResult(ok: true, cfg: cfg, waitSec: 0, triesLeft: 5);
  }
  final wait = secondsLeft(cfg.lockedUntil, now);
  if (wait > 0) {
    return PinResult(ok: false, cfg: cfg, waitSec: wait, triesLeft: 0);
  }
  if (hashPin(pin, cfg.salt!) == cfg.hash) {
    return PinResult(
      ok: true,
      cfg: cfg.copyWith(fails: 0, lockedUntil: 0),
      waitSec: 0,
      triesLeft: 5,
    );
  }
  final fails = cfg.fails + 1;
  final next = cfg.copyWith(fails: fails, lockedUntil: pauseUntil(fails, now));
  return PinResult(
    ok: false,
    cfg: next,
    waitSec: secondsLeft(next.lockedUntil, now),
    triesLeft: math.max(0, 5 - fails),
  );
}

PinResult tryWord(LockCfg cfg, String word, int now) {
  if (cfg.wordHash == null || cfg.wordSalt == null) {
    return PinResult(ok: false, cfg: cfg, waitSec: 0, triesLeft: 0);
  }
  final wait = secondsLeft(cfg.wordLockedUntil, now);
  if (wait > 0) {
    return PinResult(ok: false, cfg: cfg, waitSec: wait, triesLeft: 0);
  }
  if (hashWord(word, cfg.wordSalt!) == cfg.wordHash) {
    return PinResult(
      ok: true,
      cfg: cfg.copyWith(wordFails: 0, wordLockedUntil: 0),
      waitSec: 0,
      triesLeft: 5,
    );
  }
  final wordFails = cfg.wordFails + 1;
  final next = cfg.copyWith(wordFails: wordFails, wordLockedUntil: pauseUntil(wordFails, now));
  return PinResult(
    ok: false,
    cfg: next,
    waitSec: secondsLeft(next.wordLockedUntil, now),
    triesLeft: math.max(0, 5 - wordFails),
  );
}
