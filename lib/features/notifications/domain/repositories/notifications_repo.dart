import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/notification_entity.dart';

abstract class NotificationsRepo {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications();

  Future<Either<Failure, bool>> markAsRead(String id);

  Future<Either<Failure, bool>> markAllAsRead();
}
