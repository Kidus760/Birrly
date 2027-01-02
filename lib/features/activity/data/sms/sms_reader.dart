import 'dart:io' show Platform;
import 'package:another_telephony/telephony.dart';

class RawSms {
  RawSms(this.id, this.address, this.body, this.dateMs);
  final String id, address, body;
  final int dateMs;
}

@pragma('vm:entry-point')
void backgroundSmsHandler(SmsMessage message) {
  // Executed in background isolate when an SMS is received.
  // The app will parse and ingest the new SMS when resumed or active.
}

bool _isListening = false;

/// Registers the real-time incoming SMS listener.
/// Calls [onIncoming] whenever a new SMS arrives in foreground.
void startSmsListener(void Function(SmsMessage message) onIncoming) {
  if (!Platform.isAndroid || _isListening) return;
  try {
    final telephony = Telephony.instance;
    telephony.listenIncomingSms(
      onNewMessage: onIncoming,
      onBackgroundMessage: backgroundSmsHandler,
    );
    _isListening = true;
  } catch (_) {}
}

Future<List<RawSms>> readInbox({int max = 5000}) async {
  if (!Platform.isAndroid) return [];
  try {
    final telephony = Telephony.instance;
    final list = await telephony.getInboxSms(
      columns: [SmsColumn.ID, SmsColumn.ADDRESS, SmsColumn.BODY, SmsColumn.DATE],
      sortOrder: [OrderBy(SmsColumn.DATE, sort: Sort.DESC)],
    );
    return [
      for (final m in list.take(max))
        if (m.body != null && m.address != null)
          RawSms('${m.id}', m.address!, m.body!, m.date ?? 0),
    ];
  } catch (_) {
    return [];
  }
}
