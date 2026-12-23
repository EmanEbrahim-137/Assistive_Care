class DateRangeQuery {
  final DateTime? fromDate;
  final DateTime? toDate;
  final int page;
  final int limit;

  const DateRangeQuery({
    this.fromDate,
    this.toDate,
    this.page = 1,
    this.limit = 20,
  });

  Map<String, String> toQueryParameters() {
    return {
      if (fromDate != null) 'from': fromDate!.toIso8601String(),
      if (toDate != null) 'to': toDate!.toIso8601String(),
      'page': '$page',
      'limit': '$limit',
    };
  }

  DateRangeQuery nextPage() {
    return DateRangeQuery(
      fromDate: fromDate,
      toDate: toDate,
      page: page + 1,
      limit: limit,
    );
  }
}

class PaginatedResponse<T> {
  final List<T> items;
  final int page;
  final int limit;
  final int total;
  final bool hasMore;

  const PaginatedResponse({
    required this.items,
    required this.page,
    required this.limit,
    required this.total,
    required this.hasMore,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) itemFromJson,
  ) {
    final rawList = (json['items'] as List<dynamic>? ?? const []);
    final items = rawList
        .map((e) => itemFromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    final page = (json['page'] as num?)?.toInt() ?? 1;
    final limit = (json['limit'] as num?)?.toInt() ?? items.length;
    final total = (json['total'] as num?)?.toInt() ?? items.length;
    final hasMore =
        (json['hasMore'] as bool?) ?? (page * limit < total);

    return PaginatedResponse(
      items: items,
      page: page,
      limit: limit,
      total: total,
      hasMore: hasMore,
    );
  }
}
