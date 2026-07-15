import 'dart:async';

import 'package:logger/logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import 'package:NexGard/config/api_path.dart';

/// User Socket.IO client for redemption live updates.
/// Never treat socket payloads as business truth for wallet balances —
/// REST (`/redeem` + `/redeem/confirm`) is the source of truth.
class UserSocketService {
  UserSocketService();

  io.Socket? _socket;
  String? _token;
  bool _isReady = false;

  final _readyController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _redemptionConfirmedController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _redemptionUsedController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _connectionController = StreamController<bool>.broadcast();

  Stream<Map<String, dynamic>> get onReady => _readyController.stream;
  Stream<Map<String, dynamic>> get onRedemptionConfirmed =>
      _redemptionConfirmedController.stream;
  Stream<Map<String, dynamic>> get onRedemptionUsed =>
      _redemptionUsedController.stream;
  Stream<bool> get onConnectionChanged => _connectionController.stream;

  bool get isConnected => _socket?.connected ?? false;
  bool get isReady => _isReady;

  Future<void> connect(String token) async {
    final trimmed = token.trim();
    if (trimmed.isEmpty) return;
    if (_token == trimmed && isConnected) return;

    await disconnect();
    _token = trimmed;
    _isReady = false;

    _socket = io.io(
      ApiPath.socketUrl,
      io.OptionBuilder()
          .setPath('/socket.io')
          .setTransports(['websocket', 'polling'])
          .setAuth({
            'token': trimmed,
            'actorType': 'user',
          })
          .enableReconnection()
          .setReconnectionAttempts(8)
          .setReconnectionDelay(2000)
          .build(),
    );

    _socket!
      ..onConnect((_) {
        Logger().i('User socket connected');
        _connectionController.add(true);
      })
      ..onDisconnect((_) {
        Logger().w('User socket disconnected');
        _isReady = false;
        _connectionController.add(false);
      })
      ..onConnectError((error) {
        Logger().e('User socket connect error: $error');
        _isReady = false;
        _connectionController.add(false);
      })
      ..on('socket:ready', (data) {
        _isReady = true;
        Logger().i('User socket ready: $data');
        final map = _asMap(data);
        if (map != null) _readyController.add(map);
      })
      ..on('redemption:confirmed', (data) {
        Logger().i('redemption:confirmed: $data');
        final map = _asMap(data);
        if (map != null) _redemptionConfirmedController.add(map);
      })
      ..on('redemption:used', (data) {
        Logger().i('redemption:used: $data');
        final map = _asMap(data);
        if (map != null) _redemptionUsedController.add(map);
      });

    _socket!.connect();
  }

  Future<void> disconnect() async {
    _socket?.dispose();
    _socket = null;
    _token = null;
    _isReady = false;
    if (!_connectionController.isClosed) {
      _connectionController.add(false);
    }
  }

  Map<String, dynamic>? _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return null;
  }
}
