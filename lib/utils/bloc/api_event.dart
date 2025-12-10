import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_event.freezed.dart';

/// Generic event for API calls
@freezed
class ApiEvent with _$ApiEvent {
  /// Trigger initial load
  const factory ApiEvent.load() = _Load;

  /// Trigger refresh (pull-to-refresh or manual refresh)
  const factory ApiEvent.refresh() = _Refresh;

  /// Retry after error
  const factory ApiEvent.retry() = _Retry;

  /// You can also add a custom payload event
  const factory ApiEvent.withParams(Map<String, dynamic> params) = _WithParams;
}
