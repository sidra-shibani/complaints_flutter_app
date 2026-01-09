import 'package:complaints_app/const/strings.dart';

import 'package:complaints_app/datasource/model/register_model.dart';
import 'package:dio/dio.dart';
import 'dart:convert';
import 'dart:developer';

class AuthService {
  late Dio dio;

  AuthService() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 300),
        receiveTimeout: const Duration(seconds: 300),
        responseType: ResponseType.json,
        followRedirects: true,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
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

  Future<Response> login(String identifier, String password) {
    final body = {'identifier': identifier, 'password': password};
    return dio.post('/auth/login', data: json.encode(body));
  }

  Future<Response> signUp(RegisterUser model) {
    final body = model.toJson();

    return dio.post('/auth/register', data: json.encode(body));
  }

  Future<Response> otpVer(String email, String otp) {
    final body = {'identifier': email, 'otp': otp};
    return dio.post('/auth/verify-otp', data: json.encode(body));
  }
}
