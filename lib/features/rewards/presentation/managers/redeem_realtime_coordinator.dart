import 'dart:async';

import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/core/service/user_socket_service.dart';
import 'package:NexGard/features/rewards/domain/entities/confirm_redeem_input.dart';
import 'package:NexGard/features/rewards/domain/entities/confirm_redeem_result_entity.dart';
import 'package:NexGard/features/rewards/domain/entities/redemption_socket_payload_entity.dart';
import 'package:NexGard/features/rewards/domain/use_case/rewards_use_cases.dart';
import 'package:NexGard/main.dart';
import 'package:logger/logger.dart';

/// Tracks an open redeem session and calls `/redeem/confirm` when a
/// redemption socket event arrives for the pending code **after** the QR
/// sheet session has started. Never auto-confirms right after `/redeem`.
class RedeemRealtimeCoordinator {
  RedeemRealtimeCoordinator({
    UserSocketService? socketService,
    ConfirmRedeemUseCase? confirmRedeemUseCase,
  })  : _socket = socketService ?? getIt<UserSocketService>(),
        _confirmRedeem =
            confirmRedeemUseCase ?? getIt<ConfirmRedeemUseCase>() {
    _confirmedSub = _socket.onRedemptionConfirmed.listen(_onConfirmed);
    _usedSub = _socket.onRedemptionUsed.listen(_onUsed);
  }

  final UserSocketService _socket;
  final ConfirmRedeemUseCase _confirmRedeem;

  StreamSubscription<Map<String, dynamic>>? _confirmedSub;
  StreamSubscription<Map<String, dynamic>>? _usedSub;

  String? _rewardId;
  String? _redemptionId;
  String? _clinicId;
  String? _code;
  bool _confirmInFlight = false;
  bool _confirmedViaRest = false;

  final _confirmedController =
      StreamController<RedemptionSocketPayloadEntity>.broadcast();
  final _usedController =
      StreamController<RedemptionSocketPayloadEntity>.broadcast();
  final _confirmResultController =
      StreamController<ConfirmRedeemResultEntity>.broadcast();
  final _errorController = StreamController<String>.broadcast();

  Stream<RedemptionSocketPayloadEntity> get onConfirmed =>
      _confirmedController.stream;
  Stream<RedemptionSocketPayloadEntity> get onUsed => _usedController.stream;
  Stream<ConfirmRedeemResultEntity> get onConfirmResult =>
      _confirmResultController.stream;
  Stream<String> get onError => _errorController.stream;

  bool get hasPendingSession =>
      _redemptionId != null && _redemptionId!.isNotEmpty && !_confirmedViaRest;

  Future<void> ensureConnected() async {
    final token = dataManager.getToken();
    if (token == null || token.isEmpty) return;
    await _socket.connect(token);
  }

  Future<void> startPendingSession({
    required String rewardId,
    required String redemptionId,
    required String code,
    String? clinicId,
  }) async {
    _rewardId = rewardId;
    _redemptionId = redemptionId;
    _code = code;
    _clinicId = clinicId;
    _confirmInFlight = false;
    _confirmedViaRest = false;
    await ensureConnected();
  }

  void clearPendingSession() {
    _rewardId = null;
    _redemptionId = null;
    _clinicId = null;
    _code = null;
    _confirmInFlight = false;
  }

  Future<void> _onConfirmed(Map<String, dynamic> raw) async {
    final payload = RedemptionSocketPayloadEntity.fromJson(raw);
    if (!_matchesPending(payload)) return;
    if (!_confirmedController.isClosed) {
      _confirmedController.add(payload);
    }
    // Session must already be active (QR sheet open) — then confirm.
    await confirmPending();
  }

  Future<void> _onUsed(Map<String, dynamic> raw) async {
    final payload = RedemptionSocketPayloadEntity.fromJson(raw);
    if (!_matchesPending(payload)) return;
    if (!_usedController.isClosed) {
      _usedController.add(payload);
    }

    // Clinic scanned / used the code — deduct via REST unless already done.
    if (payload.pointsDeducted == true) {
      _confirmedViaRest = true;
      clearPendingSession();
      return;
    }

    await confirmPending();
  }

  bool _matchesPending(RedemptionSocketPayloadEntity payload) {
    if (_redemptionId == null || _redemptionId!.isEmpty) return false;

    final payloadRedemptionId = payload.redemptionId?.trim();
    if (payloadRedemptionId != null &&
        payloadRedemptionId.isNotEmpty &&
        payloadRedemptionId == _redemptionId) {
      return true;
    }

    final payloadCode = payload.effectiveCode;
    final pendingCode = _code?.trim();
    if (payloadCode != null &&
        pendingCode != null &&
        payloadCode == pendingCode) {
      return true;
    }

    return false;
  }

  Future<ConfirmRedeemResultEntity?> confirmPending() async {
    if (_confirmedViaRest || _confirmInFlight) return null;
    final rewardId = _rewardId;
    final redemptionId = _redemptionId;
    if (rewardId == null ||
        rewardId.isEmpty ||
        redemptionId == null ||
        redemptionId.isEmpty) {
      return null;
    }

    _confirmInFlight = true;
    try {
      await ensureConnected();
      final result = await _confirmRedeem(
        ConfirmRedeemInput(
          rewardId: rewardId,
          redemptionId: redemptionId,
          code: _code,
          clinicId: _clinicId,
        ),
      );

      return result.fold(
        (failure) {
          Logger().e('Confirm redeem failed: ${failure.message}');
          if (!_errorController.isClosed) {
            _errorController.add(failure.message);
          }
          return null;
        },
        (data) {
          _confirmedViaRest = true;
          if (!_confirmResultController.isClosed) {
            _confirmResultController.add(data);
          }
          clearPendingSession();
          return data;
        },
      );
    } finally {
      _confirmInFlight = false;
    }
  }

  void dispose() {
    _confirmedSub?.cancel();
    _usedSub?.cancel();
    _confirmedController.close();
    _usedController.close();
    _confirmResultController.close();
    _errorController.close();
  }
}
