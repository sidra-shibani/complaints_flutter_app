import 'package:complaints_app/bussiness/notification_cubit/notify_state.dart';
import 'package:complaints_app/datasource/model/notification_model.dart';
import 'package:complaints_app/datasource/repository/notifications_repo.dart';
import 'package:complaints_app/presentation/screens/ComplaintDetails_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationCubit extends Cubit<NotificationsState> {
  final NotificationsRepo repository;

  NotificationCubit(this.repository) : super(NotifyInitial());

  Future<void> fetchallNotification() async {
    emit(NotifyLoading());

    final response = await repository.getnotify();
    print(response);
    response.fold((error) {
      emit(NotifyError(error.message));
    }, (data) => emit(NotifyLoaded(data)));
  }

  Future<void> markNotificationAsRead({
    required AppNotification notification,
    required BuildContext context,
  }) async {
    // لو كان مقروء لا تعيد الطلب
    if (!notification.isUnread) {
      _navigateToComplaint(context, notification);
      return;
    }

    final result = await repository.markAsRead(notification.id);

    result.fold(
      (error) {
        // ممكن لاحقًا Snackbar
      },
      (_) {
        if (state is NotifyLoaded) {
          final current = (state as NotifyLoaded).response.notifications;

          final updated = current.map((n) {
            if (n.id == notification.id) {
              return AppNotification(
                id: n.id,
                type: n.type,
                notifiableType: n.notifiableType,
                notifiableId: n.notifiableId,
                payload: n.payload,
                readAt: DateTime.now(),
                createdAt: n.createdAt,
                updatedAt: DateTime.now(),
              );
            }
            return n;
          }).toList();

          emit(NotifyLoaded(NotificationsResponse(notifications: updated)));
        }

        _navigateToComplaint(context, notification);
      },
    );
  }

  void _navigateToComplaint(
    BuildContext context,
    AppNotification notification,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ComplaintDetailsScreen(
          complaintId: notification.payload.complaintId,
        ),
      ),
    );
  }
}
