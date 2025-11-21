import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // Provider с lazy = true (по умолчанию, но явно указано)
    MultiProvider(
      providers: [
        ChangeNotifierProvider<NotesProvider>(
          create: (_) => NotesProvider(),
          lazy: true,
        ),
        // Пример Provider.value
        Provider<String>.value(
          value: 'Простые заметки', // заголовок приложения
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appTitle = Provider.of<String>(context);

    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        // НАВИГАЦИЯ ЧЕРЕЗ onGenerateRoute
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const HomePage(),
            );
          case '/add':
            return MaterialPageRoute(
              builder: (_) => const AddNotePage(),
            );
          case '/edit':
            final args = settings.arguments as EditNoteArgs;
            return MaterialPageRoute(
              builder: (_) => EditNotePage(args: args),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(child: Text('Страница не найдена')),
              ),
            );
        }
      },
      initialRoute: '/',
    );
  }
}

/// Модель + Provider

class NotesProvider extends ChangeNotifier {
  final List<String> _notes = ['Первая заметка', 'Вторая заметка'];

  List<String> get notes => List.unmodifiable(_notes);

  void addNote(String text) {
    _notes.add(text);
    notifyListeners();
  }

  void updateNote(int index, String text) {
    _notes[index] = text;
    notifyListeners();
  }

  void removeNote(int index) {
    _notes.removeAt(index);
    notifyListeners();
  }

  void reorderNotes(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final item = _notes.removeAt(oldIndex);
    _notes.insert(newIndex, item);
    notifyListeners();
  }
}

/// Аргументы для экрана редактирования

class EditNoteArgs {
  final int index;
  final String text;

  EditNoteArgs({required this.index, required this.text});
}

/// HOME

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final notesProvider = context.watch<NotesProvider>();
    final notes = notesProvider.notes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: notes.isEmpty
            ? const Center(child: Text('Пока нет заметок'))
            : ReorderableListView.builder(
                // Можно тянуть за всю заметку
                buildDefaultDragHandles: false,
                itemCount: notes.length,
                onReorder: (oldIndex, newIndex) {
                  context
                      .read<NotesProvider>()
                      .reorderNotes(oldIndex, newIndex);
                },
                itemBuilder: (context, index) {
                  final text = notes[index];

                  return ReorderableDelayedDragStartListener(
                    key: ValueKey('note_$index'),
                    index: index,
                    // тянем за весь child по долгому тапу
                    child: Card(
                      child: ListTile(
                        title: Text(text),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: 'Удалить',
                              onPressed: () {
                                context
                                    .read<NotesProvider>()
                                    .removeNote(index);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              tooltip: 'Редактировать',
                              onPressed: () {
                                Navigator.of(context).pushNamed(
                                  '/edit',
                                  arguments: EditNoteArgs(
                                    index: index,
                                    text: text,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}


/// ADD

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<NotesProvider>().addNote(text);
    Navigator.of(context).pop(); // вернуться на Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Текст заметки',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Сохранить'),
            ),
          ],
        ),
      ),
    );
  }
}

/// EDIT

class EditNotePage extends StatefulWidget {
  final EditNoteArgs args;

  const EditNotePage({super.key, required this.args});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.args.text);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<NotesProvider>().updateNote(widget.args.index, text);
    Navigator.of(context).pop(); // назад на Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Текст заметки',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Сохранить изменения'),
            ),
          ],
        ),
      ),
    );
  }
}
