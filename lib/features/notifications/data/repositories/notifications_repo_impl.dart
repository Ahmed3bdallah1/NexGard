import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notifications_repo.dart';
import '../data_source/notifications_data_source.dart';

class NotificationsRepoImpl implements NotificationsRepo {
  final NotificationsDataSource dataSource;

  NotificationsRepoImpl(this.dataSource);

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      final res = await dataSource.getNotifications();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> markAsRead(String id) async {
    try {
      await dataSource.markAsRead(id);
      return const Right(true);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> markAllAsRead() async {
    try {
      await dataSource.markAllAsRead();
      return const Right(true);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
