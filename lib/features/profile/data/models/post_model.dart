import '../../domain/entities/post.dart';

class PostModel extends Post {
  const PostModel({
    required super.id,
    required super.title,
    required super.body,
  });

  factory PostModel.fromJson(Object? json) {
    if (json case {
      'id': final int id,
      'title': final String title,
      'body': final String body,
    }) {
      return PostModel(id: id, title: title, body: body);
    }

    throw const FormatException('Invalid post JSON');
  }
}
