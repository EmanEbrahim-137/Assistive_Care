class PaginatedResponse<T> {
  final List<T> data;
  final int total;
  final int page;
  final int pageSize;
  final bool hasMore;

  PaginatedResponse({
    required this.data,
    required this.total,
    required this.page,
    required this.pageSize,
  }) : hasMore = (page * pageSize) < total;

  factory PaginatedResponse.singlePage(List<T> data) {
    return PaginatedResponse(
      data: data,
      total: data.length,
      page: 1,
      pageSize: data.length,
    );
  }

  PaginatedResponse<T> copyWith({
    List<T>? data,
    int? total,
    int? page,
    int? pageSize,
  }) {
    return PaginatedResponse(
      data: data ?? this.data,
      total: total ?? this.total,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}
