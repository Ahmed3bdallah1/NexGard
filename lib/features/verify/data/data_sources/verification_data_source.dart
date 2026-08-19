import '../../../../../config/api_path.dart';
import '../../../../../core/service/webservice/dio_helper.dart';

abstract class AuthVerifyOtpDataSource {
  Future<void> resend(
    String identifier, {
    String purpose = AuthOtpPurpose.verifyAccount,
  });
}

class AuthVerifyOtpDataSourceImpl implements AuthVerifyOtpDataSource {
  final ApiService apiService;

  AuthVerifyOtpDataSourceImpl(this.apiService);

  @override
  Future<void> resend(
    String identifier, {
    String purpose = AuthOtpPurpose.verifyAccount,
  }) async {
    await apiService.post<Map<String, dynamic>>(
      url: ApiPath.resendOtp,
      requestBody: {
        'identifier': identifier,
        'purpose': purpose,
      },
      returnDataOnly: false,
      skipAuth: true,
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
      url: ApiPath.resetPassword,
      requestBody: {
        'identifier': emailOrPhone,
        'code': code,
        'purpose': AuthOtpPurpose.resetPassword,
      },
    );
    return res;
  }

  @override
  Future<bool> resend({String? emailOrPhone}) async {
    return send(emailOrPhone: emailOrPhone);
  }

  @override
  Future<bool> send({String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'identifier': emailOrPhone},
      returnDataOnly: false,
    );
    return res['success'] as bool? ?? true;
  }
}

class CheckPhoneDataSourceImpl implements VerificationDataSource {
  final ApiService apiService;

  CheckPhoneDataSourceImpl(this.apiService);

  @override
  Future<bool> verify(String code, {String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.resetPassword,
      requestBody: {
        'identifier': emailOrPhone,
        'code': code,
        'purpose': AuthOtpPurpose.resetPassword,
      },
    );
    return res;
  }

  @override
  Future<bool> resend({String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'identifier': emailOrPhone},
      returnDataOnly: false,
    );
    return res['success'] as bool? ?? true;
  }

  @override
  Future<bool> send({String? emailOrPhone}) async {
    final res = await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {'identifier': emailOrPhone},
      returnDataOnly: false,
    );
    return res['success'] as bool? ?? true;
  }
}
