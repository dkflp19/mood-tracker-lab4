import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mood_tracker/data/sample_entries.dart';
import 'package:mood_tracker/main.dart';
import 'package:mood_tracker/models/mood_entry.dart';
import 'package:mood_tracker/widgets/mood_card.dart';

/// Renders the app in a window tall enough for every card to be built.
Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(400, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MoodTrackerApp());
}

Finder get saveButton => find.widgetWithText(FilledButton, 'Save entry');

void main() {
  // Replaces "Save is disabled until a score is chosen": the button is now
  // always enabled and shows an error instead (ACCEPTANCE.md, criterion 1).
  testWidgets('saving without a score shows an error and adds nothing',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(saveButton);
    await tester.pump();

    expect(find.text('Choose a score from 1 to 10'), findsOneWidget);
    expect(find.byType(MoodCard), findsNWidgets(sampleEntries.length));
  });

  testWidgets('saving an entry puts it at the top of the history',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, '3'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Rainy walk home');
    await tester.tap(saveButton);
    await tester.pump();

    expect(find.byType(MoodCard), findsNWidgets(sampleEntries.length + 1));
    expect(
      find.descendant(
        of: find.byType(MoodCard).first,
        matching: find.text('Rainy walk home'),
      ),
      findsOneWidget,
    );
  });

  // Criterion 3.
  testWidgets('a note over the limit shows an error and adds nothing',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, '3'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'a' * (maxNoteLength + 1));
    await tester.tap(saveButton);
    await tester.pump();

    expect(
      find.text('Keep the note to $maxNoteLength characters or fewer'),
      findsOneWidget,
    );
    expect(find.byType(MoodCard), findsNWidgets(sampleEntries.length));
  });

  // Criterion 4.
  testWidgets('the note is saved trimmed and the form is cleared',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, '3'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), '  Rainy walk home  ');
    await tester.tap(saveButton);
    await tester.pump();

    expect(
      find.descendant(
        of: find.byType(MoodCard).first,
        matching: find.text('Rainy walk home'),
      ),
      findsOneWidget,
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, isEmpty);
    final chip = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, '3'));
    expect(chip.selected, isFalse);
  });
}
