import 'dart:convert';

import 'package:http/http.dart' as http;

class ServerException implements Exception {
  const ServerException(this.statusCode);

  final int statusCode;
}

class ApiClient {
  const ApiClient(this._client, {this.timeout = const Duration(seconds: 15)});

  final http.Client _client;

  final Duration timeout;

  Future<Object?> getJson(Uri uri) async {
    final response = await _client.get(uri).timeout(timeout);

    if (response.statusCode != 200) {
      throw ServerException(response.statusCode);
    }

    return jsonDecode(utf8.decode(response.bodyBytes));
  }
}
