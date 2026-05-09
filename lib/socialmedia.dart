String generateSocialMediaQR(String platform, String username) {
  switch (platform) {
    case "Instagram":
      return "https://instagram.com/$username";
    case "WhatsApp":
      return "https://wa.me/$username"; // Username should be in phone number format
    case "LinkedIn":
      return "https://linkedin.com/in/$username";
    case "Facebook":
      return "https://facebook.com/$username";
    default:
      return "";
  }
}
