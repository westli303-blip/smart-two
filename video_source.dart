/// Vídeo legal com uma ou mais faixas de idioma (um arquivo por idioma).
class LegalVideo {
  final String id;
  final String title;
  final Map<String, String> audios; // idioma -> URL

  const LegalVideo({
    required this.id,
    required this.title,
    required this.audios,
  });
}
