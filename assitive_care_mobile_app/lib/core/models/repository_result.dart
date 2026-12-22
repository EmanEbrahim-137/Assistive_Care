class RepositoryResult<T> {
  final T data;
  final bool isOffline;
  final bool isStale;
  final DateTime lastUpdated;

  const RepositoryResult({
    required this.data,
    required this.isOffline,
    required this.isStale,
    required this.lastUpdated,
  });
}
