import 'package:material_ui/material_ui.dart';

import '../models/mood_entry.dart';
import 'mood_score_selector.dart';

/// A form for recording a new mood entry.
class MoodEntryForm extends StatefulWidget {
  const MoodEntryForm({super.key, required this.onSubmit});

  /// Called with the new entry when the user saves it.
  final ValueChanged<MoodEntry> onSubmit;

  @override
  State<MoodEntryForm> createState() => _MoodEntryFormState();
}

class _MoodEntryFormState extends State<MoodEntryForm> {
  int? _score;
  final _noteController = TextEditingController();

  @override
  void dispose() {
    // A controller holds listeners and resources, an int doesn't.
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final note = _noteController.text.trim();
    widget.onSubmit(
      MoodEntry(
        score: _score!,
        note: note.isEmpty ? null : note,
        createdAt: DateTime.now(),
      ),
    );
    setState(() => _score = null);
    _noteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'How are you feeling?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            // Without setState the value changes but nothing rebuilds,
            // so the chip never lights up.
            MoodScoreSelector(
              selectedScore: _score,
              onChanged: (score) => setState(() => _score = score),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _score == null ? null : _save,
              child: const Text('Save entry'),
            ),
          ],
        ),
      ),
    );
  }
}
