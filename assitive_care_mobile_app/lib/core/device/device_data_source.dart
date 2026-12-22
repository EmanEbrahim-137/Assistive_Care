import 'dart:async';
import '../fixtures/app_seed_fixtures.dart';

class WatchVitalsPacket {
  final int heartRate;
  final int hrvMs;
  final double skinTempCelsius;
  final double gsrMicroSiemens;
  final int noiseDb;
  final int batteryPercent;
  final DateTime timestamp;

  const WatchVitalsPacket({
    required this.heartRate,
    required this.hrvMs,
    required this.skinTempCelsius,
    required this.gsrMicroSiemens,
    required this.noiseDb,
    required this.batteryPercent,
    required this.timestamp,
  });

  factory WatchVitalsPacket.fromJson(Map<String, dynamic> json) {
    return WatchVitalsPacket(
      heartRate: (json['heartRate'] as num).toInt(),
      hrvMs: (json['hrvMs'] as num).toInt(),
      skinTempCelsius: (json['skinTempCelsius'] as num).toDouble(),
      gsrMicroSiemens: (json['gsrMicroSiemens'] as num).toDouble(),
      noiseDb: (json['noiseDb'] as num).toInt(),
      batteryPercent: (json['batteryPercent'] as num?)?.toInt() ?? 82,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'heartRate': heartRate,
        'hrvMs': hrvMs,
        'skinTempCelsius': skinTempCelsius,
        'gsrMicroSiemens': gsrMicroSiemens,
        'noiseDb': noiseDb,
        'batteryPercent': batteryPercent,
        'timestamp': timestamp.toIso8601String(),
      };
}

class WatchConnectionStatus {
  final String deviceName;
  final bool isConnected;
  final int batteryPercent;
  final DateTime lastSyncedAt;

  const WatchConnectionStatus({
    required this.deviceName,
    required this.isConnected,
    required this.batteryPercent,
    required this.lastSyncedAt,
  });
}

abstract class DeviceDataSource {
  Stream<WatchVitalsPacket> get vitalsStream;
  Stream<WatchConnectionStatus> get connectionStream;
  Future<WatchVitalsPacket> readLatestVitals();
  Future<void> syncAacCardIds(List<String> cardIds);
  Future<void> pushCalmingSettings(Map<String, dynamic> settingsJson);
  Future<void> sendSosSignal();
  void dispose();
}

class SimulatedCareWatchDataSource implements DeviceDataSource {
  late final StreamController<WatchVitalsPacket> _vitalsController =
      StreamController<WatchVitalsPacket>.broadcast(
    onListen: _startTimer,
    onCancel: _stopTimerIfUnused,
  );
  late final StreamController<WatchConnectionStatus> _connectionController =
      StreamController<WatchConnectionStatus>.broadcast(
    onListen: _startTimer,
    onCancel: _stopTimerIfUnused,
  );

  Timer? _timer;
  int _tick = 0;

  @override
  Stream<WatchVitalsPacket> get vitalsStream => _vitalsController.stream;

  @override
  Stream<WatchConnectionStatus> get connectionStream =>
      _connectionController.stream;

  void _startTimer() {
    if (_timer != null) return;
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      _tick++;
      final delta = (_tick % 3) - 1; // -1, 0, +1
      if (!_vitalsController.isClosed) {
        _vitalsController.add(
          WatchVitalsPacket(
            heartRate: 96 + delta,
            hrvMs: 38 - delta,
            skinTempCelsius: 34.1,
            gsrMicroSiemens: 6.8 + (delta * 0.1),
            noiseDb: 78 + delta,
            batteryPercent: 82,
            timestamp: DateTime.now(),
          ),
        );
      }
      if (!_connectionController.isClosed) {
        _connectionController.add(
          WatchConnectionStatus(
            deviceName: 'CareWatch v2',
            isConnected: true,
            batteryPercent: 82,
            lastSyncedAt: DateTime.now(),
          ),
        );
      }
    });
  }

  void _stopTimerIfUnused() {
    if (!_vitalsController.hasListener && !_connectionController.hasListener) {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  Future<WatchVitalsPacket> readLatestVitals() async {
    return AppSeedFixtures.latestWatchVitals();
  }

  @override
  Future<void> syncAacCardIds(List<String> cardIds) async {
    await Future.delayed(const Duration(milliseconds: 250));
  }

  @override
  Future<void> pushCalmingSettings(Map<String, dynamic> settingsJson) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  Future<void> sendSosSignal() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _vitalsController.close();
    _connectionController.close();
  }
}
