import 'dart:io';

import 'package:complaints_app/datasource/WebServer/complaint_server.dart';
import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:complaints_app/datasource/model/error.dart';
import 'package:complaints_app/datasource/model/onecomplaint_model.dart';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ComplaintRepo {
  final ComplaintServer service;

  ComplaintRepo(this.service);

  Future<Either<ApiError, ComplaintResponse>> createComp(
    Complaint model,
  ) async {
    try {
      final response = await service.createComp(model);

      return Right(ComplaintResponse.fromJson(response.data));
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

  Future<Either<ApiError, MyComplaintsResponse>> getComp() async {
    try {
      final response = await service.getallcopmlaints();

      return Right(MyComplaintsResponse.fromJson(response.data));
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

  Future<Either<ApiError, UpdateStatusResponse>> updateStatus(
    int complaintId,
    String status,
  ) async {
    try {
      final response = await service.updateComplaintStatus(complaintId, status);

      return Right(UpdateStatusResponse.fromJson(response.data));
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

  Future<Either<ApiError, OneComplaintResponse>> getCompbyId(
    int complaintId,
  ) async {
    try {
      final response = await service.getComplaintById(complaintId);

      return Right(OneComplaintResponse.fromJson(response.data));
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
}
