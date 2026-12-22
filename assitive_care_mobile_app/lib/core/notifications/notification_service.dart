import 'dart:async';

class AppNotificationPayload {
  final String id;
  final String title;
  final String body;
  final String severity;
  final DateTime receivedAt;

  const AppNotificationPayload({
    required this.id,
    required this.title,
    required this.body,
    required this.severity,
    required this.receivedAt,
  });

  factory AppNotificationPayload.fromJson(Map<String, dynamic> json) {
    return AppNotificationPayload(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      severity: json['severity'] as String? ?? 'info',
      receivedAt: json['receivedAt'] != null
          ? DateTime.parse(json['receivedAt'] as String)
          : DateTime.now(),
    );
  }
}

abstract class NotificationService {
  Stream<AppNotificationPayload> get incomingNotifications;
  Future<void> initialize();
  Future<void> showLocalNotification({
    required String title,
    required String body,
    String severity = 'info',
  });
  Future<void> scheduleMedicationReminder({
    required String medicationId,
    required String medicationName,
    required String timeLabel,
  });
  Future<void> registerPushToken(String token);
  void dispose();
}

class LocalNotificationService implements NotificationService {
  final StreamController<AppNotificationPayload> _controller =
      StreamController<AppNotificationPayload>.broadcast();
  final List<AppNotificationPayload> _history = [];

  List<AppNotificationPayload> get history => List.unmodifiable(_history);

  @override
  Stream<AppNotificationPayload> get incomingNotifications =>
      _controller.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> showLocalNotification({
    required String title,
    required String body,
    String severity = 'info',
  }) async {
    final payload = AppNotificationPayload(
      id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      body: body,
      severity: severity,
      receivedAt: DateTime.now(),
    );
    _history.insert(0, payload);
    if (!_controller.isClosed) {
      _controller.add(payload);
    }
  }

  @override
  Future<void> scheduleMedicationReminder({
    required String medicationId,
    required String medicationName,
    required String timeLabel,
  }) async {
    await showLocalNotification(
      title: 'تذكير بموعد الدواء',
      body: '$medicationName • $timeLabel',
      severity: 'info',
    );
  }

  @override
  Future<void> registerPushToken(String token) async {}

  @override
  void dispose() {
    _controller.close();
  }
}
