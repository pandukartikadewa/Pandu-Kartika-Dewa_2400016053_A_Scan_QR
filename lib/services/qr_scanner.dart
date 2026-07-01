class QRScannerService {
  static bool isUrl(String value) {
    return value.startsWith("http://") || value.startsWith("https://");
  }
}
