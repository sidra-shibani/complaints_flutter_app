import 'dart:io';

import 'package:complaints_app/datasource/WebServer/notification_server.dart';

import 'package:complaints_app/datasource/model/error.dart';
import 'package:complaints_app/datasource/model/notification_model.dart';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class NotificationsRepo {
  final NotificationServer service;

  NotificationsRepo(this.service);

  Future<Either<ApiError, NotificationsResponse>> getnotify() async {
    try {
      final response = await service.getallnotifications();

      return Right(NotificationsResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      return Left(
        ApiError(
          statusCode: dioErr.response?.statusCode ?? 0,
          message: message,
          responseBody: dioErr.response?.data.toString() ?? '',
        ),
      );
    } on SocketException {
      return Left(
        ApiError(
          statusCode: 0,
          message: 'No Internet connection',
          responseBody: '',
        ),
      );
    } catch (e) {
      return Left(ApiError(message: 'Unexpected error: $e'));
    }
  }

  Future<Either<ApiError, Unit>> markAsRead(String notificationId) async {
    try {
      await service.markAsRead(notificationId);
      return const Right(unit);
    } on DioException catch (dioErr) {
      return Left(
        ApiError(
          statusCode: dioErr.response?.statusCode ?? 0,
          message: dioErr.message ?? 'Error marking notification as read',
          responseBody: dioErr.response?.data.toString() ?? '',
        ),
      );
    } catch (e) {
      return Left(ApiError(message: 'Unexpected error: $e'));
    }
  }
}
