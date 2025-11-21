import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<dynamic> get(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url), headers: defaultHeaders)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        // Decode JSON response
        return jsonDecode(response.body);
      } else {
        // Handle server errors
        throw Exception(
            "Failed to fetch data: ${response.statusCode} ${response.reasonPhrase}");
      }
    } catch (e) {
      print("API GET error: $e");
      throw Exception("Network error: $e");
    }
  }
}
