import 'package:complaints_app/datasource/model/notification_model.dart';

abstract class NotificationsState {}

class NotifyInitial extends NotificationsState {}

class NotifyLoading extends NotificationsState {}

class NotifyError extends NotificationsState {
  final String message;
  NotifyError(this.message);
}

class NotifyLoaded extends NotificationsState {
  final NotificationsResponse response;
  NotifyLoaded(this.response);
}
