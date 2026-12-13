import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:global_study_ai/main.dart';

const captureScreens = bool.fromEnvironment('CAPTURE_SCREENSHOTS');

void main() {
  setUp(() {
    // Use a consistent phone-sized test viewport for evidence captures.
  });

  testWidgets(
    'capture home screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/01-home.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );

  testWidgets(
    'capture preferences screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.tap(find.byTooltip('Study preferences'));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/02-preferences.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );

  testWidgets(
    'capture results screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.scrollUntilVisible(
        find.text('Explore all opportunities'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Explore all opportunities'));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/03-results.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );

  testWidgets(
    'capture details screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.scrollUntilVisible(
        find.text('Explore all opportunities'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Explore all opportunities'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Türkiye Scholarships').first);
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/04-details.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );

  testWidgets(
    'capture saved screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.scrollUntilVisible(
        find.text('Explore all opportunities'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Explore all opportunities'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Türkiye Scholarships').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Save opportunity'));
      await tester.tap(find.text('Save opportunity'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Saved').last);
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/05-saved.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );

  testWidgets(
    'capture roadmap screen',
    (tester) async {
      if (!captureScreens) return;
      tester.view.physicalSize = const Size(432, 960);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const GlobalStudyAI());
      await tester.tap(find.text('Roadmap').last);
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/06-roadmap.png'),
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    },
    skip: !captureScreens,
  );
}
