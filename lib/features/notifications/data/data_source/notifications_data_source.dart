import '../../../../../config/api_path.dart';
import '../../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/notification_entity.dart';

abstract class NotificationsDataSource {
  Future<List<NotificationEntity>> getNotifications();

  Future<void> markAsRead(int id);

  Future<void> markAllAsRead();
}

class NotificationsDataSourceImpl implements NotificationsDataSource {
  final ApiService apiService;

  NotificationsDataSourceImpl(this.apiService);

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    final res = await apiService.get<List>(
      url: ApiPath.notifications,
      queryParameters: const {'page': 1, 'limit': 20},
      returnDataOnly: true,
    );
    return res
        .map((e) => NotificationEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> markAsRead(int id) async {
    await apiService.patch(
      url: ApiPath.notificationRead(id.toString()),
      returnDataOnly: false,
    );
  }

  @override
  Future<void> markAllAsRead() async {
    await apiService.patch(
      url: ApiPath.notificationsReadAll,
      returnDataOnly: false,
    );
  }
}
