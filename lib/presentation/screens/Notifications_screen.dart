import 'package:complaints_app/bussiness/notification_cubit/notify_cubit.dart';
import 'package:complaints_app/bussiness/notification_cubit/notify_state.dart';
import 'package:complaints_app/presentation/widgets/notification_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: BlocBuilder<NotificationCubit, NotificationsState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<NotificationCubit>().fetchallNotification();
            },
            child: _buildBody(state),
          );
        },
      ),
    );
  }

  Widget _buildBody(NotificationsState state) {
    if (state is NotifyLoading) {
      return ListView(
        children: const [
          SizedBox(height: 300),
          Center(child: CircularProgressIndicator()),
        ],
      );
    }

    if (state is NotifyError) {
      return ListView(
        children: [
          SizedBox(height: 300),
          Center(child: Text(state.message)),
        ],
      );
    }

    if (state is NotifyLoaded) {
      final notifications = state.response.notifications;

      if (notifications.isEmpty) {
        return ListView(
          children: const [
            SizedBox(height: 300),
            Center(child: Text("لا يوجد إشعارات")),
          ],
        );
      }

      return ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return NotificationTile(notification: notifications[index]);
        },
      );
    }

    return ListView();
  }
}
