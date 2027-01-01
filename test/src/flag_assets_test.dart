import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:jovial_svg/jovial_svg.dart';

void main() {
  group('flag assets', () {
    test('do not use SVG markers, which jovial_svg does not draw', () {
      final flagsWithMarkers = Directory('res/svg')
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.svg'))
          .where((file) => file.readAsStringSync().contains('<marker'))
          .map((file) => file.uri.pathSegments.last)
          .toList();

      expect(flagsWithMarkers, isEmpty);
    });

    for (final flagCode in ['us', 'um']) {
      test('$flagCode has its 50 stars', () async {
        const width = 640;
        const height = 480;
        final flag = ScalableImage.fromSIBytes(
          File('res/si/$flagCode.si').readAsBytesSync(),
        );
        final recorder = ui.PictureRecorder();
        flag.paint(ui.Canvas(recorder));
        final image = await recorder.endRecording().toImage(width, height);
        final pixels = (await image.toByteData())!;

        // Nine rows, alternating between six and five stars.
        var stars = 0;
        for (var row = 0; row < 9; row++) {
          for (var column = 0; column < (row.isEven ? 6 : 5); column++) {
            final x = (row.isEven ? 30 : 61) + column * 61;
            final y = 25 + row * 26;
            if (pixels.getUint32((y * width + x) * 4) == 0xFFFFFFFF) stars++;
          }
        }

        expect(stars, 50);
      });
    }
  });
}
