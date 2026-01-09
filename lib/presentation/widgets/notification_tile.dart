import 'package:complaints_app/bussiness/notification_cubit/notify_cubit.dart';
import 'package:complaints_app/datasource/model/notification_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationTile extends StatelessWidget {
  final AppNotification notification;

  const NotificationTile({super.key, required this.notification});
  String getStatusText(String status) {
    switch (status) {
      case "resolved":
        return "تم حلها";
      case "pending":
        return "قيد الانتظار";
      case "in_process":
        return "قيد المعالجة";
      case "rejected":
        return "مرفوضة";
      default:
        return "غير معروفة";
    }
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "resolved":
        return const Color.fromRGBO(76, 175, 80, 1);
      case "pending":
        return const Color.fromRGBO(255, 152, 0, 1);
      case "in_process":
        return const Color.fromRGBO(33, 150, 243, 1);
      case "rejected":
        return const Color.fromRGBO(244, 67, 54, 1);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = notification.isUnread;

    return InkWell(
      onTap: () {
        context.read<NotificationCubit>().markNotificationAsRead(
          notification: notification,
          context: context,
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUnread ? Colors.blue.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(
              Icons.notifications,
              color: isUnread ? Colors.blue : Colors.grey,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.payload.message,
                    style: TextStyle(
                      fontWeight: isUnread
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "رقم الشكوى: ${notification.payload.complaintId}",
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  Text(
                    getStatusText(notification.payload.status),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: getStatusColor(notification.payload.status),
                    ),
                  ),
                ],
              ),
            ),
            if (isUnread)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
