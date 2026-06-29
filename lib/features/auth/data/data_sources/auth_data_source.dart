
import '../../../../../config/api_path.dart';
import '../../../../../core/service/local_data_manager.dart';
import '../../../../../core/service/webservice/dio_helper.dart';
import '../../../../../models/user_model.dart';

abstract class AuthDataSource {
  Future<void> requestLoginOtp(String phone);

  Future<UserAuthResponseModel> verifyLoginOtp({
    required String phone,
    required String code,
  });

  Future<UserAuthResponseModel> register(Map<String, dynamic> data);

  Future<UserAuthResponseModel> verifyRegistrationOtp({
    required String userId,
    required String code,
  });

  Future<void> resendRegistrationOtp(String userId);

  Future<UserModel> getMyProfile();

  Future<bool> logOut();

  Future<void> deleteAccount();

  Future<UserAuthResponseModel> refreshToken(String refreshToken);
}

class AuthDataSourceImpl extends AuthDataSource {
  final ApiService apiService;

  AuthDataSourceImpl(this.apiService);

  String _phoneField(Map<String, dynamic> data) =>
      (data['phoneNumber'] ?? data['phone'])?.toString() ?? '';

  Map<String, dynamic> _registerBody(Map<String, dynamic> data) => {
        'fullName': data['fullName'] ?? data['name'],
        'identityNumber': data['identityNumber'],
        'dateOfBirth': data['dateOfBirth'],
        'email': data['email'],
        'phone': _phoneField(data),
        'password': data['password'],
        'preferredLanguage': data['preferredLanguage'] ?? 'ar',
      };

  @override
  Future<void> requestLoginOtp(String phone) async {
    await apiService.post(
      url: ApiPath.login,
      requestBody: {'phoneNumber': phone},
      returnDataOnly: false,
    );
  }

  @override
  Future<UserAuthResponseModel> verifyLoginOtp({
    required String phone,
    required String code,
  }) async {
    final res = await apiService.post(
      url: ApiPath.loginVerifyOtp,
      requestBody: {
        'phoneNumber': phone,
        'code': code,
      },
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(res);
  }

  @override
  Future<UserAuthResponseModel> register(Map<String, dynamic> data) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.register,
      requestBody: _registerBody(data),
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<UserAuthResponseModel> verifyRegistrationOtp({
    required String userId,
    required String code,
  }) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.verifyOtp,
      requestBody: {
        'userId': int.parse(userId),
        'code': code,
        'purpose': AuthOtpPurpose.verification,
      },
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<void> resendRegistrationOtp(String userId) async {
    await apiService.post(
      url: ApiPath.resendOtp,
      requestBody: {
        'userId': int.parse(userId),
        'purpose': AuthOtpPurpose.verification,
      },
      returnDataOnly: false,
    );
  }

  @override
  Future<UserModel> getMyProfile() async {
    final response = await apiService.get(
      url: ApiPath.me,
      returnDataOnly: true,
    );
    return UserModel.fromJson(response);
  }

  @override
  Future<bool> logOut() async {
    final refreshToken = dataManager.getRefreshToken();
    await apiService.post(
      url: ApiPath.logout,
      requestBody: refreshToken == null ? null : {'refreshToken': refreshToken},
      returnDataOnly: false,
    );
    return true;
  }

  @override
  Future<void> deleteAccount() async {
    await apiService.delete(
      url: ApiPath.deleteAccount,
      returnDataOnly: false,
    );
  }

  @override
  Future<UserAuthResponseModel> refreshToken(String refreshToken) async {
    final res = await apiService.post(
      url: ApiPath.refreshToken,
      requestBody: {'refreshToken': refreshToken},
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(res);
  }
}
