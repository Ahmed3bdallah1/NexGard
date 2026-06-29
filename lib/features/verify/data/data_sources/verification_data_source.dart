import '../../../../../config/api_path.dart';
import '../../../../../core/service/webservice/dio_helper.dart';

/// Data source for patient/auth OTP endpoints after registration.
abstract class AuthVerifyOtpDataSource {
  Future<void> resend(String userId);
}

class AuthVerifyOtpDataSourceImpl implements AuthVerifyOtpDataSource {
  final ApiService apiService;

  AuthVerifyOtpDataSourceImpl(this.apiService);

  @override
  Future<void> resend(String userId) async {
    await apiService.post<Map<String, dynamic>>(
      url: ApiPath.resendOtp,
      requestBody: {
        'userId': int.parse(userId),
        'purpose': AuthOtpPurpose.verification,
      },
      returnDataOnly: false,
    );
  }
}

abstract class VerificationDataSource {
  Future<bool> verify(String code, {String? emailOrPhone});

  Future<bool> resend({String? emailOrPhone});

  Future<bool> send({String? emailOrPhone});
}

class VerifiyDataSourceImpl implements VerificationDataSource {
  final ApiService apiService;

  VerifiyDataSourceImpl(this.apiService);

  @override
  Future<bool> verify(String code, {String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'code': code, 'phone': emailOrPhone},
    );
    return res;
  }

  @override
  Future<bool> resend({String? emailOrPhone}) async {
    return send(emailOrPhone: emailOrPhone);
  }

  @override
  Future<bool> send({String? emailOrPhone}) async {
    final res = await apiService.post(url: ApiPath.forgotPassword);
    return res;
  }
}

class CheckPhoneDataSourceImpl implements VerificationDataSource {
  final ApiService apiService;

  CheckPhoneDataSourceImpl(this.apiService);

  @override
  Future<bool> verify(String code, {String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.resetPassword,
      requestBody: {'code': code, 'phone': emailOrPhone},
    );
    return res;
  }

  @override
  Future<bool> resend({String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'phone': emailOrPhone},
      returnDataOnly: false,
    );
    return res['success'] as bool;
  }

  @override
  Future<bool> send({String? emailOrPhone, Map<String, dynamic>? data}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'phone': emailOrPhone},
      returnDataOnly: false,
    );
    return res['success'] as bool;
  }
}
