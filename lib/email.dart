String generateEmailQR(String recipient, String subject, String body) {
  String encodedSubject = Uri.encodeComponent(subject);
  String encodedBody = Uri.encodeComponent(body);
  return "mailto:$recipient?subject=$encodedSubject&body=$encodedBody";
}
