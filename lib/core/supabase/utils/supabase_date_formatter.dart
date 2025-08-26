String supabaseDateFormatter(DateTime date) {
  return date.toIso8601String().split('T')[0]; // Extracts YYYY-MM-DD
}

String supabaseDateTimeFormatter(DateTime dateTime) {
  final formatted = dateTime.toIso8601String();
  // Convert from "2006-06-30T02:52:17.671577" to "2006-06-30 02:52:17.671577+00"
  return '${formatted.replaceFirst('T', ' ')}+00';
}

