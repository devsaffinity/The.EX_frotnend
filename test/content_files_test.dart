import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/widgets/content_video_player.dart';

ContentDoc _doc({
  String contentType = '',
  String videoUrl = '',
  String pdfUrl = '',
}) => ContentDoc(
  id: 'c',
  title: 'T',
  speaker: 'S',
  speakerId: '',
  category: 'Teaching',
  description: '',
  createdAt: null,
  contentType: contentType,
  videoUrl: videoUrl,
  pdfUrl: pdfUrl,
);

void main() {
  group('ContentDoc files', () {
    test('a video item has a video and no document', () {
      final ContentDoc d = _doc(
        contentType: 'video',
        videoUrl:
            'https://firebasestorage.googleapis.com/v0/b/x/o/v.mp4?alt=media',
      );
      expect(d.hasVideo, true);
      expect(d.hasPdf, false);
      expect(d.hasFile, true);
    });

    test('a pdf item has a document and no video', () {
      final ContentDoc d = _doc(
        contentType: 'pdf',
        pdfUrl:
            'https://firebasestorage.googleapis.com/v0/b/x/o/n.pdf?alt=media',
      );
      expect(d.hasPdf, true);
      expect(d.hasVideo, false);
    });

    test('empty or non-http links count as no file', () {
      expect(_doc(contentType: 'video').hasFile, false);
      expect(
        _doc(videoUrl: 'blob:abc', pdfUrl: 'gs://bucket/x.pdf').hasFile,
        false,
      );
    });

    test('saving keeps the file links so a saved item still opens', () {
      final Map<String, dynamic> saved = _doc(
        contentType: 'video',
        videoUrl: 'https://example.com/v.mp4',
      ).toSavedMap();
      expect(saved['videoUrl'], 'https://example.com/v.mp4');
      expect(saved['contentType'], 'video');
    });
  });

  group('Parse.bytes', () {
    test('matches the sizes shown in the admin', () {
      expect(Parse.bytes(119411614), '113.9 MB');
      expect(Parse.bytes(10415), '10.2 KB');
      expect(Parse.bytes(512), '512 B');
      expect(Parse.bytes(0), '');
    });
  });

  group('ContentVideoPlayer.formatDuration', () {
    test('long and short videos', () {
      expect(
        ContentVideoPlayer.formatDuration(
          const Duration(minutes: 64, seconds: 39),
        ),
        '1:04:39',
      );
      expect(
        ContentVideoPlayer.formatDuration(const Duration(seconds: 65)),
        '1:05',
      );
      expect(ContentVideoPlayer.formatDuration(Duration.zero), '0:00');
    });
  });
}
