String extractJsonObject(String text) {
  var cleaned = text
      .replaceAll(RegExp(r'```json', caseSensitive: false), '')
      .replaceAll('```', '')
      .trim();

  final start = cleaned.indexOf('{');
  final end = cleaned.lastIndexOf('}');
  if (start == -1 || end == -1 || end <= start) {
    throw FormatException('No JSON object found in model response');
  }
  return cleaned.substring(start, end + 1);
}