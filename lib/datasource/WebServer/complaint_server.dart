import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:complaints_app/const/strings.dart';
import 'package:complaints_app/datasource/model/complain_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ComplaintServer {
  late Dio dio;

  ComplaintServer() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 66),
        responseType: ResponseType.json,
        followRedirects: true,
        headers: {
          "Accept": "application/json",
          // "Content-Type": "application/json",
        },
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String? token = prefs.getString('auth_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          } else {
            options.headers.remove('Authorization');
          }

          log('[REQUEST] → ${options.method} ${options.uri}');
          log('Headers: ${options.headers}');
          if (options.data != null) log('Body: ${options.data}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          log(
            '[RESPONSE] ← ${response.statusCode} ${response.requestOptions.uri}',
          );
          log('Response: ${jsonEncode(response.data)}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          log('[ERROR] ❌ ${e.type} ${e.message}');
          if (e.response != null) {
            log('Status Code: ${e.response?.statusCode}');
            log('Error Body: ${jsonEncode(e.response?.data)}');
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<Response> createComp(Complaint model) async {
    FormData formData = FormData();

    formData.fields
      ..add(MapEntry('type', model.type))
      ..add(MapEntry('gov_id', model.gov.toString()))
      ..add(MapEntry('location', model.location))
      ..add(MapEntry('body', model.body))
      ..add(MapEntry('status', model.status));

    for (var m in model.media) {
      File file = File(m.url);
      formData.files.add(
        MapEntry(
          'media[]', // حسب ما يستقبل السيرفر، غالباً array باسم media[]
          await MultipartFile.fromFile(file.path, filename: m.originalName),
        ),
      );
    }

    return dio.post('/citizen/complaints', data: formData);
  }

  Future<Response> getallcopmlaints() {
    return dio.get('/citizen/user-complaints');
  }

  Future<Response> updateComplaintStatus(int id, String status) {
    return dio.put(
      '/citizen/updatestatuscomplaints/$id/status',
      data: {'status': status},
    );
  }

  Future<Response> getComplaintById(int id) {
    return dio.get('/citizen/getonecomplaint/$id');
  }
}
