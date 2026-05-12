import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/post_entity.dart';
import '../../../domain/usecases/get_posts_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getPostsUseCase) : super(const HomeInitial()) {
    on<HomePostsLoadRequested>(_onPostsLoadRequested);
    on<HomePostsRefreshRequested>(_onPostsRefreshRequested);
    on<HomePostsLoadMoreRequested>(_onPostsLoadMoreRequested);
  }

  final GetPostsUseCase _getPostsUseCase;

  int _currentPage = 1;
  static const _pageSize = 20;

  Future<void> _onPostsLoadRequested(
    HomePostsLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    _currentPage = 1;

    final result = await _getPostsUseCase(
      GetPostsParams(page: _currentPage, limit: _pageSize),
    );

    result.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (posts) => emit(
        HomeLoaded(posts: posts, hasReachedMax: posts.length < _pageSize),
      ),
    );
  }

  Future<void> _onPostsRefreshRequested(
    HomePostsRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    _currentPage = 1;
    final result = await _getPostsUseCase(
      const GetPostsParams(page: 1, limit: _pageSize),
    );

    result.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (posts) => emit(
        HomeLoaded(posts: posts, hasReachedMax: posts.length < _pageSize),
      ),
    );
  }

  Future<void> _onPostsLoadMoreRequested(
    HomePostsLoadMoreRequested event,
    Emitter<HomeState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HomeLoaded) return;
    if (currentState.hasReachedMax || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));
    _currentPage++;

    final result = await _getPostsUseCase(
      GetPostsParams(page: _currentPage, limit: _pageSize),
    );

    result.fold(
      (failure) {
        _currentPage--;
        emit(currentState.copyWith(isLoadingMore: false));
      },
      (newPosts) => emit(
        currentState.copyWith(
          posts: [...currentState.posts, ...newPosts],
          hasReachedMax: newPosts.length < _pageSize,
          isLoadingMore: false,
        ),
      ),
    );
  }
}
