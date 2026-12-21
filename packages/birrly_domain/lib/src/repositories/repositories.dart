import '../entities/models.dart';
import '../logic/pin.dart';
import '../statuses/view_state.dart';

/// Raw SMS message read from device inbox or fake data source.
class RawSmsMessage {
  const RawSmsMessage({
    required this.id,
    required this.address,
    required this.body,
    required this.dateMs,
  });

  final String id;
  final String address;
  final String body;
  final int dateMs;
}

/// Boundary for reading/persisting user finance state.
abstract interface class FinanceRepository {
  Future<FinanceState> load();
  Future<void> save(FinanceState state);
}

/// Boundary for reading/persisting app lock PIN configuration.
abstract interface class LockRepository {
  Future<LockCfg?> loadLock();
  Future<void> saveLock(LockCfg cfg);
}

/// Boundary for reading/persisting user preferences (theme, language, flags).
abstract interface class SettingsRepository {
  Future<String> getThemeMode();
  Future<void> setThemeMode(String mode);

  Future<String> getLanguage();
  Future<void> setLanguage(String language);

  Future<bool> getHideBalance();
  Future<void> setHideBalance(bool hide);

  Future<bool> getOnboardingSeen();
  Future<void> setOnboardingSeen(bool seen);
}

/// Boundary for SMS permissions and inbox access.
abstract interface class SmsInboxRepository {
  Future<SmsAccessStatus> checkAccess({bool ask = false});
  Future<void> openSystemSettings();
  Future<List<RawSmsMessage>> readInbox({int max = 5000});
}
