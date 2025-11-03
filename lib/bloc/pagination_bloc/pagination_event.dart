abstract class PaginationEvent {}

class PaginationFetch extends PaginationEvent {
  final Map<String, dynamic>? filters;
  PaginationFetch({this.filters});
}

class PaginationFetchNext extends PaginationEvent {}

class PaginationRefresh extends PaginationEvent {
  final Map<String, dynamic>? filters;
  PaginationRefresh({this.filters});
}
