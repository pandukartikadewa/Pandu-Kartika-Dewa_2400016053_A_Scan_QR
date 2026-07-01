class QRGeneratorService {
  static bool validate(String text) {
    return text.trim().isNotEmpty;
  }

  static String generate(String text) {
    return text.trim();
  }
}
