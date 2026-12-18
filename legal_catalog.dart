import '../models/video_source.dart';

/// Vídeos que você tem direito de distribuir.
/// Para dublagem: adicione 'Português': 'URL do SEU arquivo dublado'.
const sampleVideo = LegalVideo(
  id: 'bbb',
  title: 'Big Buck Bunny',
  audios: {
    'Original':
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    // 'Português': 'https://seu-servidor.com/bbb_pt.mp4',
  },
);
