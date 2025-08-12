import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = "http://localhost:3000/api";

  static Future<dynamic> get(String endpoint) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint'));
    _handleResponse(response);
    return json.decode(response.body);
  }

  static Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse('$baseUrl/$endpoint'),
      headers: {"Content-Type": "application/json"},
      body: json.encode(body),
    );
    _handleResponse(response);
    return json.decode(response.body);
  }

  static void _handleResponse(http.Response response) {
    if (response.statusCode >= 400) {
      throw Exception("Error ${response.statusCode}: ${response.body}");
    }
  }
}
