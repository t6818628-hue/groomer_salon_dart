bool isNotEmptyString(String? value) {
  if (value == null) return false;
  return value.trim().isNotEmpty;
}

bool isPositiveNumber(num value) {
  return value > 0;
}

// Валидация даты (для записей)
bool isValidDateTime(String value) {
  try {
    final dateTime = DateTime.parse(value);
    final isoString = dateTime.toIso8601String().substring(0, 10);
    final inputDate = value.substring(0, value.contains('T') ? 10 : value.indexOf(' '));
    if (isoString != inputDate) return false;
    return true;
  } catch (e) {
    return false;
  }
}