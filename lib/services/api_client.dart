import 'package:meridian/services/api_response.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'dart:io';

import 'package:meridian/services/response_handler.dart';

typedef ReqObj = Map<String, dynamic>;
typedef FromJson = Function(ReqObj);

class APIClient {
  APIClient.privateConst();

  static final APIClient _instance = APIClient.privateConst();

  factory APIClient() {
    return _instance;
  }

  String? _authToken;

  String? get authToken => _authToken;
  void setAuthToken([String? token]) {
    _authToken = token;
  }

  final String baseUrl = 'https://backend.tawakalsolutions.com/api/';
  // final String baseUrl = 'https://backend.meridianent.net/api/';
  // final String baseUrl = 'https://api.cricapi.com/v1/';
  Map<String, String> get _headers => {
    "Content-type": "application/json",
    "Accept": "application/json",
    "Authorization": "Bearer $_authToken",
  };
  Map<String, String> get _loginHeaders {
    return {
      'Content-Type': 'application/x-www-form-urlencoded',
      'Accept': 'application/json',
      'Authorization': 'Bearer $authToken',
    };
  }

  Future<ApiResponse<T>> login<T>({
    required String endPoint,
    ReqObj request = const {},
    // Map<String, String>? headers,
    FromJson? fromJson,
  }) async {
    try {
      final resp = await http
          .post(
            Uri.parse('$baseUrl$endPoint'),
            body: request,
            headers: _loginHeaders,
          )
          .timeout(const Duration(seconds: 60));
      return handleResponse<T>(
        resp,
        endPoint,
        request,
        fromJson,
        isLogin: true,
      );
    } on SocketException {
      return onGenError('Internet Error', endPoint, request);
    } on TimeoutException {
      return onGenError('Timeout Error', endPoint, request);
    } on FormatException {
      return onGenError('Format Error', endPoint, request);
    } on HttpException {
      return onGenError('Http Error', endPoint, request);
    } on Exception {
      return onGenError('Unknown Error', endPoint, request);
    } catch (e) {
      return onGenError(e.toString(), endPoint, request);
    }
  }

  Future<ApiResponse<T>> get<T>({
    required String endPoint,
    ReqObj request = const {},
    FromJson? fromJson,
  }) async {
    try {
      final url = '$baseUrl$endPoint';
      final queryParams = request.map(
        (key, value) => MapEntry(key, value?.toString()),
      );
      final parsedUrl = Uri.parse(url).replace(queryParameters: queryParams);
      final resp = await http
          .get(parsedUrl, headers: _headers)
          .timeout(const Duration(seconds: 30));
      return handleResponse<T>(resp, url, request, fromJson);
    } on SocketException {
      return onGenError('Internet Error', endPoint, request);
    } on TimeoutException {
      return onGenError('Timeout Error', endPoint, request);
    } on FormatException {
      return onGenError('Format Error', endPoint, request);
    } on HttpException {
      return onGenError('Http Error', endPoint, request);
    } on Exception {
      return onGenError('Unknown Error', endPoint, request);
    } catch (e) {
      return onGenError('$e', endPoint, request);
    }
  }

  Future<ApiResponse<T>> post<T>({
    required String endPoint,
    ReqObj request = const {},
    Map<String, String>? headers,
    FromJson? fromJson,
  }) async {
    try {
      final resp = await http
          .post(
            Uri.parse('$baseUrl$endPoint'),
            body: jsonEncode(request),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 60));
      return handleResponse<T>(resp, endPoint, request, fromJson);
    } on SocketException {
      return onGenError('Internet Error', endPoint, request);
    } on TimeoutException {
      return onGenError('Timeout Error', endPoint, request);
    } on FormatException {
      return onGenError('Format Error', endPoint, request);
    } on HttpException {
      return onGenError('Http Error', endPoint, request);
    } on Exception {
      return onGenError('Unknown Error', endPoint, request);
    } catch (e) {
      return onGenError(e.toString(), endPoint, request);
    }
  }

  Future<ApiResponse<T>> patch<T>({
    required String endPoint,
    ReqObj request = const {},
    Map<String, String>? headers,
    bool isLogin = false,
    FromJson? fromJson,
  }) async {
    try {
      final resp = await http
          .patch(
            Uri.parse('$baseUrl$endPoint'),
            body: jsonEncode(request),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 60));
      return handleResponse<T>(
        resp,
        endPoint,
        request,
        fromJson,
        isLogin: isLogin,
      );
    } on SocketException {
      return onGenError('Internet Error', endPoint, request);
    } on TimeoutException {
      return onGenError('Timeout Error', endPoint, request);
    } on FormatException {
      return onGenError('Format Error', endPoint, request);
    } on HttpException {
      return onGenError('Http Error', endPoint, request);
    } on Exception {
      return onGenError('Unknown Error', endPoint, request);
    } catch (e) {
      return onGenError(e.toString(), endPoint, request);
    }
  }

  Future<ApiResponse<T>> postMultiPart<T>({
    required String endPoint,
    String filePath = '',
    Map<String, String>? headers,
    FromJson? fromJson,
  }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endPoint'),
      );

      request.files.add(await http.MultipartFile.fromPath('file', filePath));
      request.headers.addAll({
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
        'Authorization': 'Bearer $authToken',
      });

      final resp = await request.send().timeout(const Duration(seconds: 60));

      if (resp.statusCode == 200) {
        final respBody = await http.Response.fromStream(resp);
        final body = jsonDecode(respBody.body);

        final data = fromJson != null ? fromJson(body) : body;
        return ApiResponse<T>(
          endpoint: endPoint,
          request: {'file': filePath},
          // response: resp.stream,
          status: 'Ok',
          code: resp.statusCode,
          data: data,
        );
      } else if (resp.statusCode == 422) {
        final respBody = await http.Response.fromStream(resp);
        final body = jsonDecode(respBody.body);
        return ApiResponse<T>(
          endpoint: endPoint,
          request: {'file': filePath},
          // response: resp,
          status: 'Error',
          code: resp.statusCode,
          message: '${body['detail'][0]['msg']}',
        );
      } else {
        final respBody = await http.Response.fromStream(resp);
        final body = jsonDecode(respBody.body);
        return ApiResponse<T>(
          endpoint: endPoint,
          request: {'file': filePath},
          // response: resp,
          status: 'Error',
          code: resp.statusCode,
          message: '${body['detail']}',
        );
      }
    } on SocketException {
      return onGenError('Internet Error', endPoint, {'file': filePath});
    } on TimeoutException {
      return onGenError('Timeout Error', endPoint, {'file': filePath});
    } on FormatException {
      return onGenError('Format Error', endPoint, {'file': filePath});
    } on HttpException {
      return onGenError('Http Error', endPoint, {'file': filePath});
    } on Exception {
      return onGenError('Unknown Error', endPoint, {'file': filePath});
    } catch (e) {
      return onGenError(e.toString(), endPoint, {'file': filePath});
    }
  }

  ApiResponse<T> onGenError<T>(
    String message,
    String endPoint,
    ReqObj request,
  ) {
    return ApiResponse<T>(
      status: 'Error',
      message: message,
      endpoint: endPoint,
      request: request,
      code: -1,
    );
  }
}
