import 'package:hmd_system/core/errors/app_error.dart';

class AppResult<T> {
  final T? data;
  final AppError? error;

  const AppResult._({
    this.data,
    this.error,
  });

  bool get isSuccess => error == null;

  T get requireData => data as T;

  factory AppResult.success([T? data]) => AppResult<T>._(data: data);

  factory AppResult.failure(AppError error) => AppResult<T>._(error: error);
}
