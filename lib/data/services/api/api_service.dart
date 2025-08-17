import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:logback_app/data/services/auth/auth_service.dart';

class ApiService {
  final Dio dio;
  final IAuthService authService;
  
  ApiService({required this.dio, required this.authService}) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await authService.getAuthToken();
          options.headers['Authorization'] = "Bearer $token";
          return handler.next(options);
        }
      )
    );
  }

  Future<dynamic> post(String path, {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await dio.post(path, data: body, queryParameters: queryParameters);
      return response.data; 
    } catch (e) {
      log("Failed to make POST request", error: e);
      throw Exception("Failed to make POST request: $e"); 
    }
  }

}