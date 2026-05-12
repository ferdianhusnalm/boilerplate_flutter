import 'package:core/core.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../entities/post_entity.dart';
import '../repositories/home_repository.dart';

@lazySingleton
class GetPostsUseCase extends UseCase<List<PostEntity>, GetPostsParams> {
  GetPostsUseCase(this._repository);

  final HomeRepository _repository;

  @override
  Future<ResultFuture<List<PostEntity>>> call(GetPostsParams params) {
    return _repository.getPosts(page: params.page, limit: params.limit);
  }
}

class GetPostsParams extends Equatable {
  const GetPostsParams({this.page = 1, this.limit = 20});

  final int page;
  final int limit;

  @override
  List<Object?> get props => [page, limit];
}
