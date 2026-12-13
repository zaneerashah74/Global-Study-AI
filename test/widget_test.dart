import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:global_study_ai/main.dart';

void main() {
  testWidgets('Home screen and bottom navigation render', (tester) async {
    await tester.view.setPhysicalSize(const Size(1080, 1920));
    await tester.view.setDevicePixelRatio(2);
    await tester.pumpWidget(const GlobalStudyAI());

    expect(find.text('Global Study AI'), findsOneWidget);
    expect(find.text('Featured opportunities'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Roadmap'), findsOneWidget);

    await tester.view.resetPhysicalSize();
  });

  testWidgets('Preferences form displays GPA validation', (tester) async {
    await tester.view.setPhysicalSize(const Size(1080, 1920));
    await tester.view.setDevicePixelRatio(2);
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.tap(find.byTooltip('Study preferences'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Save preferences (demo)'));
    await tester.tap(find.text('Save preferences (demo)'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid GPA.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '4.5');
    await tester.tap(find.text('Save preferences (demo)'));
    await tester.pumpAndSettle();

    expect(find.text('GPA must be between 0.00 and 4.00.'), findsOneWidget);
    await tester.view.resetPhysicalSize();
  });

  testWidgets('Search navigates to results and opens detail screen',
      (tester) async {
    await tester.view.setPhysicalSize(const Size(1080, 1920));
    await tester.view.setDevicePixelRatio(2);
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.enterText(find.byType(TextField).first, 'Hungary');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(find.text('Stipendium Hungaricum'), findsOneWidget);
    await tester.tap(find.text('Stipendium Hungaricum'));
    await tester.pumpAndSettle();

    expect(find.text('Opportunity details'), findsOneWidget);
    expect(find.text('Tempus Public Foundation'), findsOneWidget);
    await tester.view.resetPhysicalSize();
  });

  testWidgets('Roadmap displays checklist and progress', (tester) async {
    await tester.view.setPhysicalSize(const Size(1080, 1920));
    await tester.view.setDevicePixelRatio(2);
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.tap(find.text('Roadmap'));
    await tester.pumpAndSettle();

    expect(find.text('Application roadmap'), findsOneWidget);
    expect(find.text('Preparation checklist'), findsOneWidget);
    expect(find.text('2 of 6 tasks completed'), findsOneWidget);
    await tester.view.resetPhysicalSize();
  });
}
