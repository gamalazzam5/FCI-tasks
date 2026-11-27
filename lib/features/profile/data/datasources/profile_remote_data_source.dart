import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<UserModel> getUser() async {
    return UserModel.fromJson(await _apiClient.getJson(ApiEndpoints.user));
  }

  Future<List<PostModel>> getUserPosts() async {
    final json = await _apiClient.getJson(ApiEndpoints.userPosts);

    if (json case {'posts': final List<dynamic> posts}) {
      return posts.map(PostModel.fromJson).toList();
    }

    throw const FormatException('Invalid posts JSON');
  }
}
