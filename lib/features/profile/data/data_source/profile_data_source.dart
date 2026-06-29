import '../../../../../config/api_path.dart';
import '../../../../../core/service/webservice/dio_helper.dart';
import '../../../../../models/user_model.dart';

abstract class ProfileDataSource {
  Future<UserModel> getProfile();

  Future<UserModel> updateProfile(Map<String, dynamic> data);
}

class ProfileDataSourceImpl implements ProfileDataSource {
  final ApiService apiService;

  ProfileDataSourceImpl(this.apiService);

  @override
  Future<UserModel> getProfile() async {
    final res = await apiService.get(
      url: ApiPath.profile,
      returnDataOnly: true,
    );
    return UserModel.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final res = await apiService.patch(
      url: ApiPath.profile,
      requestBody: data,
      returnDataOnly: true,
    );
    return UserModel.fromJson(Map<String, dynamic>.from(res));
  }
}
