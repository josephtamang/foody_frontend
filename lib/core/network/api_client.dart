import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class ApiClient {
  Future<Map<String, String>> _getHeaders({bool includeAuth = false}) async {
    final headers = {
      "Content-Type": "application/json",
    };
    
    if (includeAuth) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    
    return headers;
  }

  Future<Map<String, dynamic>> post(
      String endpoint, Map<String, dynamic> body, {bool includeAuth = false}) async {

    print("🔵 REQUEST URL: ${AppConstants.baseUrl}$endpoint");
    print("🟡 REQUEST BODY: $body");

    final response = await http.post(
      Uri.parse("${AppConstants.baseUrl}$endpoint"),
      headers: await _getHeaders(includeAuth: includeAuth),
      body: jsonEncode(body),
    );

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> put(
      String endpoint, Map<String, dynamic> body, {bool includeAuth = false}) async {

    print("🔵 REQUEST URL: ${AppConstants.baseUrl}$endpoint");
    print("🟡 REQUEST BODY: $body");

    final response = await http.put(
      Uri.parse("${AppConstants.baseUrl}$endpoint"),
      headers: await _getHeaders(includeAuth: includeAuth),
      body: jsonEncode(body),
    );

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> get(String endpoint, {bool includeAuth = false}) async {
    print("🔵 REQUEST URL: ${AppConstants.baseUrl}$endpoint");

    final response = await http.get(
      Uri.parse("${AppConstants.baseUrl}$endpoint"),
      headers: await _getHeaders(includeAuth: includeAuth),
    );

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> delete(String endpoint, {bool includeAuth = false}) async {
    print("🔵 DELETE URL: ${AppConstants.baseUrl}$endpoint");

    final response = await http.delete(
      Uri.parse("${AppConstants.baseUrl}$endpoint"),
      headers: await _getHeaders(includeAuth: includeAuth),
    );

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> uploadFile(
    String endpoint,
    String filePath, {
    required String fieldName,
    required Uint8List fileBytes,
    required String fileName,
    bool includeAuth = false,
  }) async {
    print("🔵 UPLOAD URL: ${AppConstants.baseUrl}$endpoint");
    print("🟡 FILE NAME: $fileName");

    final uri = Uri.parse("${AppConstants.baseUrl}$endpoint");
    final request = http.MultipartRequest('PUT', uri);

    // Add auth header if needed
    if (includeAuth) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
    }

    // Add file from bytes (works on web and mobile)
    request.files.add(
      http.MultipartFile.fromBytes(
        fieldName,
        fileBytes,
        filename: fileName,
        contentType: MediaType('image', 'jpeg'),
      ),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> uploadFileWithFields(
    String endpoint, {
    required String fieldName,
    required Uint8List fileBytes,
    required String fileName,
    required Map<String, String> fields,
    bool includeAuth = false,
  }) async {
    print("🔵 UPLOAD URL: ${AppConstants.baseUrl}$endpoint");
    print("🟡 FILE NAME: $fileName");
    print("🟡 FIELDS: $fields");

    final uri = Uri.parse("${AppConstants.baseUrl}$endpoint");
    final request = http.MultipartRequest('POST', uri);

    // Add auth header if needed
    if (includeAuth) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
    }

    // Add fields
    request.fields.addAll(fields);

    // Add file from bytes
    request.files.add(
      http.MultipartFile.fromBytes(
        fieldName,
        fileBytes,
        filename: fileName,
        contentType: MediaType('image', 'jpeg'),
      ),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }

  Future<Map<String, dynamic>> uploadFileWithFieldsPut(
    String endpoint, {
    required String fieldName,
    required Uint8List fileBytes,
    required String fileName,
    required Map<String, String> fields,
    bool includeAuth = false,
  }) async {
    print("🔵 UPLOAD URL: ${AppConstants.baseUrl}$endpoint");
    print("🟡 FILE NAME: $fileName");
    print("🟡 FIELDS: $fields");

    final uri = Uri.parse("${AppConstants.baseUrl}$endpoint");
    final request = http.MultipartRequest('PUT', uri);

    // Add auth header if needed
    if (includeAuth) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
    }

    // Add fields
    request.fields.addAll(fields);

    // Add file from bytes
    request.files.add(
      http.MultipartFile.fromBytes(
        fieldName,
        fileBytes,
        filename: fileName,
        contentType: MediaType('image', 'jpeg'),
      ),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("🟢 STATUS CODE: ${response.statusCode}");
    print("🟣 RAW RESPONSE: ${response.body}");

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    } else {
      throw decoded['message'] ?? 'Unknown Error occurred';
    }
  }
}
