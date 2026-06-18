class AppError {
  final String code;
  final String message;

  const AppError({
    required this.code,
    required this.message,
  });

  static const authRequired = AppError(
    code: 'auth_required',
    message: 'Please sign in to continue.',
  );

  static const profileNotFound = AppError(
    code: 'profile_not_found',
    message: 'Profile details could not be found.',
  );

  static const unknown = AppError(
    code: 'unknown',
    message: 'Something went wrong. Please try again.',
  );
}
