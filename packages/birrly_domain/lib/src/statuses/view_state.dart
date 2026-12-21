/// Closed set of asynchronous UI/domain states so every primary screen can
/// render initial, loading, empty, data, and error outcomes explicitly.
sealed class AsyncViewState<T> {
  const AsyncViewState();
}

final class InitialState<T> extends AsyncViewState<T> {
  const InitialState();
}

final class LoadingState<T> extends AsyncViewState<T> {
  const LoadingState();
}

final class EmptyState<T> extends AsyncViewState<T> {
  const EmptyState();
}

final class DataState<T> extends AsyncViewState<T> {
  const DataState(this.data);
  final T data;
}

final class ErrorState<T> extends AsyncViewState<T> {
  const ErrorState(this.message);
  final String message;
}

/// Closed set of SMS access and sync statuses.
enum SmsAccessStatus { granted, denied, blocked }

sealed class SmsSyncStatus {
  const SmsSyncStatus();
}

final class SmsIdle extends SmsSyncStatus {
  const SmsIdle();
}

final class SmsSyncing extends SmsSyncStatus {
  const SmsSyncing();
}

final class SmsSynced extends SmsSyncStatus {
  const SmsSynced(this.addedCount);
  final int addedCount;
}

final class SmsPermissionMissing extends SmsSyncStatus {
  const SmsPermissionMissing(this.access);
  final SmsAccessStatus access;
}

final class SmsSyncFailed extends SmsSyncStatus {
  const SmsSyncFailed(this.error);
  final String error;
}
