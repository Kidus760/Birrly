import 'package:permission_handler/permission_handler.dart';

enum SmsAccess { granted, denied, blocked }

/// ask: true only from a user action (first sync, Sync now, "Allow SMS access").
Future<SmsAccess> smsAccess({bool ask = false}) async {
  var s = await Permission.sms.status;
  if (s.isGranted) return SmsAccess.granted;
  if (ask && s.isDenied) s = await Permission.sms.request();
  if (s.isGranted) return SmsAccess.granted;
  return (s.isPermanentlyDenied || s.isRestricted) ? SmsAccess.blocked : SmsAccess.denied;
}

Future<void> openSmsSettings() => openAppSettings();
