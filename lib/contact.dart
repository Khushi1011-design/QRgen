String generateContactQR(
    String firstName,
    String lastName,
    String phoneNumber,
    String email,
    String organization,
    String jobTitle) {



  return """
BEGIN:VCARD
VERSION:3.0
FN:$firstName $lastName
TEL:$phoneNumber
EMAIL:$email
ORG:$organization
TITLE:$jobTitle
END:VCARD
""";
}
