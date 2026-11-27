import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const userJson = {
  'id': 1,
  'firstName': 'Emily',
  'lastName': 'Johnson',
  'email': 'emily@example.com',
  'image': 'https://example.com/emily.png',
};

const postsJson = {
  'posts': [
    {'id': 19, 'title': 'First post', 'body': 'First body'},
  ],
};

const galleryJson = [
  {'id': '10', 'author': 'Paul'},
  {'id': '11', 'author': 'Anna'},
];

http.Response jsonResponse(Object? body, [int statusCode = 200]) {
  return http.Response(jsonEncode(body), statusCode);
}

/// A client that answers all three app endpoints successfully.
MockClient successClient() {
  return MockClient((request) async => successResponse(request));
}

http.Response successResponse(http.Request request) {
  if (request.url.host == 'picsum.photos') return jsonResponse(galleryJson);

  return switch (request.url.path) {
    '/users/1' => jsonResponse(userJson),
    '/users/1/posts' => jsonResponse(postsJson),
    _ => jsonResponse(null, 404),
  };
}
