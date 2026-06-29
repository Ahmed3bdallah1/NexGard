import 'package:NexGard/config/api_path.dart';
import 'package:NexGard/core/service/webservice/dio_helper.dart';
import 'package:NexGard/features/home/data/models/ads_pagination_model.dart';
import '../../domain/entities/ad_entity.dart';

abstract class AdsDataSource{
  Future<List<AdEntity>> getBanners();
}

class AdsDataSourceImp extends AdsDataSource {
  final ApiService apiService;

  AdsDataSourceImp({required this.apiService});
  @override
  Future<List<AdEntity>> getBanners() async{
    final res = await apiService.get(url: ApiPath.baseurl);
    return AdsPaginationModel.fromJson(res).data;
  }
}