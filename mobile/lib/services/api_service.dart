import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/analyze_response.dart';
import 'api_config.dart';

class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<AnalyzeResponse> analyzeImage(File image) async {
    final uri = Uri.parse('$apiBaseUrl/analyze');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('file', image.path));

    final streamed = await _client.send(request).timeout(
          const Duration(seconds: 30),
        );
    final response = await http.Response.fromStream(streamed);

    return _handleResponse(response);
  }

  Future<AnalyzeResponse> analyzeVideo(File video) async {
    final uri = Uri.parse('$apiBaseUrl/analyze-video');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('file', video.path));

    final streamed = await _client.send(request).timeout(
          const Duration(seconds: 45),
        );
    final response = await http.Response.fromStream(streamed);

    return _handleResponse(response);
  }

  AnalyzeResponse _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      return AnalyzeResponse.fromJson(jsonBody);
    }
    throw HttpException('Erro ${response.statusCode}: ${response.body}');
  }

  void dispose() {
    _client.close();
  }
}
