// import 'dart:async';
//
// import 'package:logger/logger.dart';
// import 'package:socket_io_client/socket_io_client.dart' as io;
//
// import 'package:NexGard/config/api_path.dart';
// import 'package:NexGard/features/remote_appointment/domain/entities/remote_appointment_socket_events.dart';
//
// class ChatSocketService {
//   ChatSocketService();
//
//   io.Socket? _socket;
//   String? _token;
//
//   final _connectionController = StreamController<bool>.broadcast();
//   final _meetingMessageController =
//       StreamController<RemoteAppointmentSocketMessage>.broadcast();
//   final _meetingHistoryController =
//       StreamController<RemoteAppointmentSocketHistoryPayload>.broadcast();
//
//   Stream<bool> get onConnectionChanged => _connectionController.stream;
//   Stream<RemoteAppointmentSocketMessage> get onMeetingMessage =>
//       _meetingMessageController.stream;
//   Stream<RemoteAppointmentSocketHistoryPayload> get onMeetingHistory =>
//       _meetingHistoryController.stream;
//
//   bool get isConnected => _socket?.connected ?? false;
//
//   Future<void> connect(String token) async {
//     final trimmed = token.trim();
//     if (trimmed.isEmpty) return;
//     if (_token == trimmed && isConnected) return;
//
//     await disconnect();
//     _token = trimmed;
//
//     _socket = io.io(
//       ApiPath.socketUrl,
//       io.OptionBuilder()
//           .setTransports(['websocket'])
//           .setAuth({'token': trimmed})
//           .enableReconnection()
//           .setReconnectionAttempts(5)
//           .setReconnectionDelay(2000)
//           .build(),
//     );
//
//     _socket!
//       ..onConnect((_) {
//         Logger().i('Chat socket connected');
//         _connectionController.add(true);
//       })
//       ..onDisconnect((_) {
//         Logger().w('Chat socket disconnected');
//         _connectionController.add(false);
//       })
//       ..onConnectError((error) {
//         Logger().e('Chat socket connect error: $error');
//         _connectionController.add(false);
//       })
//       ..on('meeting:history', (data) {
//         if (data is Map) {
//           _meetingHistoryController.add(
//             RemoteAppointmentSocketHistoryPayload.fromJson(
//               Map<String, dynamic>.from(data),
//             ),
//           );
//         }
//       })
//       ..on('meeting:message', (data) {
//         if (data is Map) {
//           _meetingMessageController.add(
//             RemoteAppointmentSocketMessage.fromJson(
//               Map<String, dynamic>.from(data),
//             ),
//           );
//         }
//       });
//
//     _socket!.connect();
//   }
//
//   Future<void> disconnect() async {
//     _socket?.dispose();
//     _socket = null;
//     _token = null;
//     _connectionController.add(false);
//   }
//
//   void joinMeetingRoom(String meetingId) {
//     if (meetingId.isEmpty || !isConnected) return;
//     _socket?.emit('meeting:join', meetingId);
//   }
//
//   void leaveMeetingRoom(String meetingId) {
//     if (meetingId.isEmpty || !isConnected) return;
//     _socket?.emit('meeting:leave', meetingId);
//   }
//
//   void emitMeetingMessage(RemoteAppointmentSocketMessage payload) {
//     if (!isConnected || payload.meetingId.isEmpty) return;
//     _socket?.emit('meeting:message', payload.toEmitJson());
//   }
//
//   void dispose() {
//     disconnect();
//     _connectionController.close();
//     _meetingMessageController.close();
//     _meetingHistoryController.close();
//   }
// }
