import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:meridian/services/api_client.dart';
import 'package:meridian/services/api_response.dart';
import 'package:meridian/services/session_manager.dart';

ApiResponse<T> handleResponse<T>(
  http.Response resp,
  String endPoint,
  ReqObj request,
  FromJson? fromJson, {
  bool isLogin = false,
}) {
  if (resp.statusCode == 200) {
    final body = jsonDecode(resp.body);

    final data = fromJson != null ? fromJson(body) : body;
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      response: resp,
      status: 'Ok',
      code: resp.statusCode,
      data: data,
    );
  } else if (resp.statusCode == 422) {
    final body = jsonDecode(resp.body);
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      response: resp,
      status: 'Error',
      code: resp.statusCode,
      message: ' ${body['detail'][0]['msg']}',
    );
  } else if (resp.statusCode == 400) {
    final body = jsonDecode(resp.body);
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      response: resp,
      status: 'Error',
      code: resp.statusCode,
      message: isLogin ? '${body['detail']['message']}' : '${body['detail']}',
    );
  } else if (resp.statusCode == 401) {
    SessionManager.logout();
    final body = jsonDecode(resp.body);
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      status: 'Error',
      code: resp.statusCode,
      message: '${body['detail'] ?? 'Unauthorized'}',
    );
  } else if (resp.statusCode == 404) {
    final body = jsonDecode(resp.body);
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      status: 'Error',
      code: resp.statusCode,
      message: '${body['detail'] ?? 'Unauthorized'}',
    );
  } else {
    final body = jsonDecode(resp.body);
    return ApiResponse<T>(
      endpoint: endPoint,
      request: request,
      response: resp,
      status: 'Error',
      code: resp.statusCode,
      message: ' ${body['detail']}',
    );
  }
}
