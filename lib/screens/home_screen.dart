import 'package:material_ui/material_ui.dart';

import '../models/mood_entry.dart';
import '../widgets/mood_card.dart';
import '../widgets/mood_entry_form.dart';
import '../widgets/mood_summary.dart';

/// The home screen: the form, a summary card and the history of entries.
/// It owns the list, so new entries show up in the summary and the history.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.initialEntries});

  final List<MoodEntry> initialEntries;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<MoodEntry> _entries;

  @override
  void initState() {
    super.initState();
    // a copy, so adding entries never changes sampleEntries
    _entries = List.of(widget.initialEntries);
  }

  void _addEntry(MoodEntry entry) {
    setState(() => _entries.insert(0, entry)); // newest first
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Tracker')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                MoodEntryForm(onSubmit: _addEntry),
                const SizedBox(height: 16),
                MoodSummary(entries: _entries),
                const SizedBox(height: 24),
                Text('History', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final entry in _entries) MoodCard(entry: entry),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
