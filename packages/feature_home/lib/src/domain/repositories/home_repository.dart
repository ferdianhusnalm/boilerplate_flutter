import 'package:core/core.dart';

import '../entities/post_entity.dart';

abstract class HomeRepository {
  Future<ResultFuture<List<PostEntity>>> getPosts({
    int page = 1,
    int limit = 20,
  });
  Future<ResultFuture<PostEntity>> getPostById(int id);
}
