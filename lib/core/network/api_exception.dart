class ApiException implements Exception {
  const ApiException(
    this.message, {
    this.statusCode,
    this.fieldErrors = const {},
  });

  final String message;
  final int? statusCode;
  final Map<String, List<String>> fieldErrors;

  String get readableMessage {
    if (fieldErrors.isEmpty) return message;
    return fieldErrors.values.expand((messages) => messages).join('\n');
  }

  @override
  String toString() => readableMessage;
}
