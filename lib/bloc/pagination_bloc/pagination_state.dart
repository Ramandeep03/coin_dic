import 'package:equatable/equatable.dart';

abstract class PaginationState<T> extends Equatable {
  @override
  List<Object?> get props => [];
}

class PaginationInitial<T> extends PaginationState<T> {}

class PaginationInitialPageLoading<T> extends PaginationState<T> {}

class PaginationLoadingNextPage<T> extends PaginationState<T> {
  final List<T> previousItems;
  PaginationLoadingNextPage({required this.previousItems});

  @override
  List<Object?> get props => [previousItems];
}

class PaginationLoaded<T> extends PaginationState<T> {
  final List<T> items;
  final bool hasReachedEnd;

  PaginationLoaded({required this.items, required this.hasReachedEnd});

  @override
  List<Object?> get props => [items, hasReachedEnd];
}

class PaginationError<T> extends PaginationState<T> {
  final String error;
  PaginationError({required this.error});

  @override
  List<Object?> get props => [error];
}
