import 'package:meridian/services/api_client.dart';
import 'package:http/http.dart';

class ApiResponse<T> {
  final String endpoint;
  final String status;
  final T? data;
  final String? message;
  final int? code;
  final ReqObj request;
  final Response? response;

  ApiResponse({
    required this.status,
    required this.endpoint,
    this.request = const {},
    this.response,
    this.data,
    this.message,
    this.code,
  });

  @override
  String toString() {
    String str = '';
    str += '${'*' * 30}\n';
    str += 'API LOGS INTERCEPTORS\n';
    str += '${'*' * 30}\n';
    str += 'ENDPOINT: $endpoint\n';
    str += 'INTERNAL HEADERS: ${response?.headers}\n';
    str += 'REQUEST: $request\n';
    str += 'STATUS: $status\n';
    str += 'CODE: $code\n';
    str += 'MESSAGE: $message\n';
    str += 'DATA: $data\n';
    str += 'STATUS CODE: ${response?.statusCode}\n';
    str += 'RESPONSE BODY: ${response?.body}\n';
    str += '*' * 30;
    return str;
  }
}
