Future<String> saveDocumentFile(String filename, String content) async {
  // Pada preview web (Chrome), penyimpanan file lokal tidak tersedia.
  return 'web-memory://$filename (${content.length} bytes)';
}
