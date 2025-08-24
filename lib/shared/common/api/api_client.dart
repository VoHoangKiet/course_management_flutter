import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;
  final String token;

  ApiClient({required this.baseUrl, required this.token});

  Map<String, String> get _headers => {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      };

  Future<http.Response> get(String endpoint) async {
    return await http.get(Uri.parse('$baseUrl$endpoint'), headers: _headers);
  }

  Future<http.Response> post(String endpoint, {Object? body}) async {
    return await http.post(Uri.parse('$baseUrl$endpoint'),
        headers: _headers, body: jsonEncode(body));
  }

  Future<http.Response> put(String endpoint, {Object? body}) async {
    return await http.put(Uri.parse('$baseUrl$endpoint'),
        headers: _headers, body: jsonEncode(body));
  }

  Future<http.Response> delete(String endpoint) async {
    return await http.delete(Uri.parse('$baseUrl$endpoint'), headers: _headers);
  }
}
