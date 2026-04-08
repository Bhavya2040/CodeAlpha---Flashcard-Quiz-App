import 'package:flutter/material.dart';
import 'models/flashcard.dart';
import 'screens/quiz_screen.dart';

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Flashcard> _flashcards = [
    Flashcard(id: '1', question: 'What is Flutter?', answer: 'A UI toolkit for building natively compiled applications.'),
    Flashcard(id: '2', question: 'Who developed Flutter?', answer: 'Google'),
  ];

  void _addFlashcard(String question, String answer) {
    setState(() {
      _flashcards.add(Flashcard(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        question: question,
        answer: answer,
      ));
    });
  }

  void _editFlashcard(String id, String question, String answer) {
    setState(() {
      final index = _flashcards.indexWhere((card) => card.id == id);
      if (index != -1) {
        _flashcards[index].question = question;
        _flashcards[index].answer = answer;
      }
    });
  }

  void _deleteFlashcard(String id) {
    setState(() {
      _flashcards.removeWhere((card) => card.id == id);
    });
  }

  void _showForm([Flashcard? flashcard]) {
    final questionController = TextEditingController(text: flashcard?.question ?? '');
    final answerController = TextEditingController(text: flashcard?.answer ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              flashcard == null ? 'Add Flashcard' : 'Edit Flashcard',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            TextField(
              controller: questionController,
              decoration: const InputDecoration(labelText: 'Question'),
            ),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(labelText: 'Answer'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (questionController.text.isNotEmpty && answerController.text.isNotEmpty) {
                  if (flashcard == null) {
                    _addFlashcard(questionController.text, answerController.text);
                  } else {
                    _editFlashcard(flashcard.id, questionController.text, answerController.text);
                  }
                  Navigator.pop(context);
                }
              },
              child: Text(flashcard == null ? 'Create' : 'Update'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Flashcards'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          if (_flashcards.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.play_arrow),
              tooltip: 'Start Quiz',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(flashcards: _flashcards),
                  ),
                );
              },
            ),
        ],
      ),
      body: _flashcards.isEmpty
          ? const Center(child: Text('No flashcards yet. Add some!'))
          : ListView.builder(
              itemCount: _flashcards.length,
              itemBuilder: (context, index) {
                final card = _flashcards[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(card.question),
                    subtitle: Text(card.answer, maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showForm(card),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteFlashcard(card.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        tooltip: 'Add Flashcard',
        child: const Icon(Icons.add),
      ),
    );
  }
}
