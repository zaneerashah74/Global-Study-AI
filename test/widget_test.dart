import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:global_study_ai/main.dart';

void main() {
  testWidgets('Home screen and bottom navigation render', (tester) async {
    await tester.pumpWidget(const GlobalStudyAI());

    expect(find.text('Global Study AI'), findsOneWidget);
    expect(find.text('Featured opportunities'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Roadmap'), findsOneWidget);
  });

  testWidgets('Preferences form validates GPA input', (tester) async {
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.tap(find.byTooltip('Study preferences'));
    await tester.pumpAndSettle();

    final saveButton = find.text('Save preferences (demo)');
    await tester.scrollUntilVisible(
      saveButton,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid GPA.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '4.5');
    await tester.scrollUntilVisible(
      saveButton,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('GPA must be between 0.00 and 4.00.'), findsOneWidget);
  });

  testWidgets('Search opens results and details', (tester) async {
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.enterText(find.byType(TextField).first, 'Hungary');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(find.text('Stipendium Hungaricum'), findsOneWidget);
    await tester.tap(find.text('Stipendium Hungaricum'));
    await tester.pumpAndSettle();

    expect(find.text('Opportunity details'), findsOneWidget);
    expect(find.text('Tempus Public Foundation'), findsOneWidget);
  });

  testWidgets('Results filters by country and funding type', (tester) async {
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.scrollUntilVisible(
      find.text('Explore all opportunities'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Explore all opportunities'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('All countries'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Germany').last);
    await tester.pumpAndSettle();
    expect(find.text('DAAD Study Scholarships'), findsOneWidget);
    expect(find.text('Türkiye Scholarships'), findsNothing);

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('All countries').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('All funding'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fully funded').last);
    await tester.pumpAndSettle();
    expect(find.text('Türkiye Scholarships'), findsOneWidget);
    expect(find.text('DAAD Study Scholarships'), findsNothing);
  });

  testWidgets('Roadmap screen shows progress and checklist', (tester) async {
    await tester.pumpWidget(const GlobalStudyAI());

    await tester.tap(find.text('Roadmap'));
    await tester.pumpAndSettle();

    expect(find.text('Application roadmap'), findsOneWidget);
    expect(find.text('Preparation checklist'), findsOneWidget);
    expect(find.text('2 of 6 tasks completed'), findsOneWidget);
  });
}
