import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://machinetest.flutter.penoft.com/api";

  // POST request
  static Future<Map<String, dynamic>> post({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    final url = Uri.parse("$baseUrl/$endpoint");

    final headers = {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    return jsonDecode(response.body);
  }

  // GET request
  static Future<Map<String, dynamic>> get({
    required String endpoint,
    String? token,
  }) async {
    final url = Uri.parse("$baseUrl/$endpoint");

    final headers = {if (token != null) "Authorization": "Bearer $token"};

    final response = await http.get(url, headers: headers);

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> postMultipart({
    required String endpoint,
    required String filePath,
    required String token,
  }) async {
    final url = Uri.parse("$baseUrl/$endpoint");
    final request = http.MultipartRequest("POST", url);

    request.headers.addAll({
      "Authorization": "Bearer ${token.trim()}",
      "Accept": "application/json",
    });

    final ext = filePath.split(".").last.toLowerCase();
    final mime = ext == "png"
        ? http.MediaType("image", "png")
        : http.MediaType("image", "jpeg");

    request.files.add(
      await http.MultipartFile.fromPath(
        "picture", // FIXED HERE
        filePath,
        contentType: mime,
      ),
    );

    final streamedResponse = await request.send();
    final result = await http.Response.fromStream(streamedResponse);

    print("STATUS: ${result.statusCode}");
    print("BODY: ${result.body}");

    if (!(result.headers["content-type"]?.contains("application/json") ??
        false)) {
      throw "Server returned non-JSON response:\n${result.body}";
    }

    return jsonDecode(result.body);
  }
}
