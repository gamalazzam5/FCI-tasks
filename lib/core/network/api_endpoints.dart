abstract final class ApiEndpoints {
  static final user = Uri.https('dummyjson.com', '/users/1');

  static final userPosts = Uri.https('dummyjson.com', '/users/1/posts');

  static final galleryImages = Uri.https('picsum.photos', '/v2/list', {
    'limit': '12',
  });

  static String galleryImage(String id) =>
      'https://picsum.photos/id/$id/300/300';
}
