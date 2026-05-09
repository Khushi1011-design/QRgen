

String generateEventQR(String eventName, String eventVenue, DateTime eventDateTime) {
  // Format date in Google Calendar format (UTC)
  String formattedDate = eventDateTime.toUtc().toIso8601String().replaceAll('-', '').replaceAll(':', '').split('.')[0] + 'Z';

  // Google Calendar event URL
  String calendarUrl =
      "https://calendar.google.com/calendar/render?action=TEMPLATE"
      "&text=${Uri.encodeComponent(eventName)}"
      "&dates=${formattedDate}/${formattedDate}"
      "&details=${Uri.encodeComponent('Event Details')}"
      "&location=${Uri.encodeComponent(eventVenue)}";

  return calendarUrl;
}
