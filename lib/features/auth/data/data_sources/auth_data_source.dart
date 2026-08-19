import '../../../../../config/api_path.dart';
import '../../../../../core/service/webservice/dio_helper.dart';
import '../../../../../models/user_model.dart';

abstract class AuthDataSource {
  Future<UserAuthResponseModel> login({
    required String email,
    required String password,
  });

  Future<UserAuthResponseModel> register(Map<String, dynamic> data);

  Future<UserAuthResponseModel> verifyOtp({
    required String identifier,
    required String code,
    required String purpose,
  });

  Future<void> resendOtp({
    required String identifier,
    required String purpose,
  });

  Future<UserModel> getMyProfile();

  Future<bool> logOut();

  Future<void> deleteAccount();

  Future<void> forgotPassword({required String identifier});

  Future<String?> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  });
}

class AuthDataSourceImpl extends AuthDataSource {
  final ApiService apiService;

  AuthDataSourceImpl(this.apiService);

  Map<String, dynamic> _registerBody(Map<String, dynamic> data) {
    final body = <String, dynamic>{
      'fullName': data['fullName'] ?? data['name'],
      'email': data['email'],
      'password': data['password'],
    };

    final phone = (data['phoneNumber'] ?? data['phone'])?.toString().trim();
    if (phone != null && phone.isNotEmpty) {
      body['phone'] = phone;
    }

    for (final key in ['city', 'facebookLink', 'instagramLink']) {
      final value = data[key]?.toString().trim();
      if (value != null && value.isNotEmpty) {
        body[key] = value;
      }
    }

    return body;
  }

  @override
  Future<UserAuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final res = await apiService.post(
      url: ApiPath.login,
      requestBody: {
        'email': email.trim(),
        'password': password,
      },
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(Map<String, dynamic>.from(res));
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
  Future<UserAuthResponseModel> verifyOtp({
    required String identifier,
    required String code,
    required String purpose,
  }) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.verifyOtp,
      requestBody: {
        'identifier': identifier.trim(),
        'code': code,
        'purpose': purpose,
      },
      returnDataOnly: false,
    );
    return UserAuthResponseModel.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<void> resendOtp({
    required String identifier,
    required String purpose,
  }) async {
    await apiService.post(
      url: ApiPath.resendOtp,
      requestBody: {
        'identifier': identifier.trim(),
        'purpose': purpose,
      },
      returnDataOnly: false,
      skipAuth: true,
    );
  }

  @override
  Future<UserModel> getMyProfile() async {
    final response = await apiService.get(
      url: ApiPath.me,
      returnDataOnly: true,
    );
    return UserModel.fromJson(Map<String, dynamic>.from(response as Map));
  }

  @override
  Future<bool> logOut() async {
    await apiService.post(
      url: ApiPath.logout,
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
  Future<void> forgotPassword({required String identifier}) async {
    await apiService.post(
      url: ApiPath.forgotPassword,
      requestBody: {
        'identifier': identifier.trim(),
      },
      returnDataOnly: false,
      skipAuth: true,
    );
  }

  @override
  Future<String?> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    final res = await apiService.post(
      url: ApiPath.resetPassword,
      requestBody: {
        'identifier': identifier.trim(),
        'code': code,
        'newPassword': newPassword,
      },
      returnDataOnly: false,
      skipAuth: true,
    );
    if (res is Map) {
      return res['message']?.toString();
    }
    return null;
  }
}
