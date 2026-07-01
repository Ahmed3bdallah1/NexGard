import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notifications_repo.dart';

class FetchNotificationsUseCase
    extends UseCaseNoParam<List<NotificationEntity>> {
  final NotificationsRepo repo;

  FetchNotificationsUseCase(this.repo);

  @override
  Future<Either<Failure, List<NotificationEntity>>> call() {
    return repo.getNotifications();
  }
}

class MarkNotificationReadUseCase extends UseCaseParam<bool, String> {
  final NotificationsRepo repo;

  MarkNotificationReadUseCase(this.repo);

  @override
  Future<Either<Failure, bool>> call(String id) => repo.markAsRead(id);
}

class MarkAllNotificationsReadUseCase extends UseCaseNoParam<bool> {
  final NotificationsRepo repo;

  MarkAllNotificationsReadUseCase(this.repo);

  @override
  Future<Either<Failure, bool>> call() => repo.markAllAsRead();
}
