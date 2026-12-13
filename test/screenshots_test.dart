import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:global_study_ai/main.dart';

const captureScreens = bool.fromEnvironment('CAPTURE_SCREENSHOTS');

void configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(432, 960);
  tester.view.devicePixelRatio = 1;
}

void resetPhoneViewport(WidgetTester tester) {
  tester.view.resetPhysicalSize();
  tester.view.resetDevicePixelRatio();
}

Future<void> openResults(WidgetTester tester, {String query = ''}) async {
  await tester.enterText(find.byType(TextField).first, query);
  await tester.testTextInput.receiveAction(TextInputAction.search);
  await tester.pumpAndSettle();
}

Future<void> openFirstOpportunity(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.text('Türkiye Scholarships').first,
    180,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(find.text('Türkiye Scholarships').first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
  'capture home screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('screenshots/01-home.png'),
    );
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);

testWidgets(
  'capture preferences screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await tester.tap(find.byTooltip('Study preferences'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('screenshots/02-preferences.png'),
    );
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);

testWidgets(
  'capture results screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await openResults(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('screenshots/03-results.png'),
    );
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);

testWidgets(
  'capture details screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await openResults(tester, query: 'Türkiye');
    await openFirstOpportunity(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('screenshots/04-details.png'),
    );
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);

testWidgets(
  'capture saved screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await openResults(tester, query: 'Türkiye');
    await openFirstOpportunity(tester);
    await tester.scrollUntilVisible(
      find.text('Save opportunity'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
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
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);

testWidgets(
  'capture roadmap screen',
  (tester) async {
    if (!captureScreens) return;
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlobalStudyAI());
    await tester.tap(find.text('Roadmap').last);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('screenshots/06-roadmap.png'),
    );
    resetPhoneViewport(tester);
  },
  skip: !captureScreens,
);
}
