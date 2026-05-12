part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomePostsLoadRequested extends HomeEvent {
  const HomePostsLoadRequested({this.page = 1});

  final int page;

  @override
  List<Object?> get props => [page];
}

class HomePostsRefreshRequested extends HomeEvent {
  const HomePostsRefreshRequested();
}

class HomePostsLoadMoreRequested extends HomeEvent {
  const HomePostsLoadMoreRequested();
}
