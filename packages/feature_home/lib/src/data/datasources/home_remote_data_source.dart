import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../models/post_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<PostModel>> getPosts({int page = 1, int limit = 20});
  Future<PostModel> getPostById(int id);
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<PostModel>> getPosts({int page = 1, int limit = 20}) async {
    final result = await _apiClient.get<List<PostModel>>(
      '/posts',
      queryParameters: {'_page': page, '_limit': limit},
      fromJson: (json) => (json as List<dynamic>)
          .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
    return result.fold(
      (failure) =>
          throw ServerException(message: failure.message, statusCode: 500),
      (posts) => posts,
    );
  }

  @override
  Future<PostModel> getPostById(int id) async {
    final result = await _apiClient.get<PostModel>(
      '/posts/$id',
      fromJson: (json) => PostModel.fromJson(json as Map<String, dynamic>),
    );
    return result.fold(
      (failure) =>
          throw ServerException(message: failure.message, statusCode: 404),
      (post) => post,
    );
  }
}
