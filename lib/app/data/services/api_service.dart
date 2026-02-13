// lib/app/data/services/api_service.dart

import 'package:get/get.dart';

class ApiService extends GetConnect {
  static const String _baseUrl = 'https://api.groceryapp.com/v1';

  @override
  void onInit() {
    httpClient.baseUrl = _baseUrl;
    httpClient.defaultContentType = 'application/json';
    httpClient.timeout = const Duration(seconds: 30);

    // Add request modifier for auth token
    // httpClient.addRequestModifier((request) async {
    //   final token = GetStorage().read('token');
    //   if (token != null) {
    //     request.headers['Authorization'] = 'Bearer $token';
    //   }
    //   return request;
    // });

    // Add response modifier
    httpClient.addResponseModifier((request, response) {
      // debugPrint('API Response: ${response.statusCode} ${request.url}');
      return response;
    });
  }

  Future<ApiResponse<T>> getRequest<T>(
    String endpoint, {
    Map<String, dynamic>? query,
    T Function(Map<String, dynamic>)? decoder,
  }) async {
    try {
      final response = await get(endpoint, query: query);
      return _handleResponse<T>(response, decoder);
    } catch (e) {
      return ApiResponse.error('Network error: $e');
    }
  }

  Future<ApiResponse<T>> postRequest<T>(
    String endpoint,
    dynamic data, {
    T Function(Map<String, dynamic>)? decoder,
  }) async {
    try {
      final response = await post(endpoint, data);
      return _handleResponse<T>(response, decoder);
    } catch (e) {
      return ApiResponse.error('Network error: $e');
    }
  }

  ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(Map<String, dynamic>)? decoder,
  ) {
    final data = response.body;
    if (response.statusCode == 200) {
      if (decoder != null) {
        return ApiResponse.success(decoder(data));
      }
      return ApiResponse.success(data as T);
    } else {
      return ApiResponse.error(data?['message'] ?? 'Request failed');
    }
  }
}

class ApiResponse<T> {
  final T? data;
  final String? message;
  final bool success;

  ApiResponse.success(this.data) : success = true, message = null;

  ApiResponse.error(this.message) : success = false, data = null;
}
