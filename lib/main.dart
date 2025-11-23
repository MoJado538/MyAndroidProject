import 'package:flutter/material.dart';
import 'tips_page.dart';

void main() => runApp(const HealthyHabitsApp());

class HealthyHabitsApp extends StatelessWidget {
  const HealthyHabitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Healthy Habits Tracker',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HabitsHomePage(),
    );
  }
}

class Habit {
  Habit({
    required this.id,
    required this.title,
    required this.image,
    this.done = false,
  });

  final String id;
  String title;
  String image; // << Added image path
  bool done;
}

class HabitsHomePage extends StatefulWidget {
  const HabitsHomePage({super.key});

  @override
  State<HabitsHomePage> createState() => _HabitsHomePageState();
}

class _HabitsHomePageState extends State<HabitsHomePage> {
  final TextEditingController _controller = TextEditingController();
  String selectedImageGlobal = 'assets/water.png';


  final List<Habit> _habits = [
    Habit(id: '1', title: 'Drink 2L water', image: 'assets/water.png'),
    Habit(id: '2', title: 'Walk 20 minutes', image: 'assets/walk.png'),
    Habit(id: '3', title: 'Sleep 7+ hours', image: 'assets/sleep.png'),
  ];

  void addHabit(String title) {
    if (title.trim().isEmpty) return;

    setState(() {
      _habits.insert(
        0,
        Habit(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title.trim(),
          image: 'assets/water.png',
        ),
      );

      _controller.clear();
      Navigator.of(context).pop();
    });
  }

  void _toggleDone(Habit habit, bool? value) {
    setState(() {
      habit.done = value ?? false;
    });
  }
  void _showAddDialog() {
    _controller.clear();
    selectedImageGlobal = 'assets/water.png'; // reset default image

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text('Add a new habit'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _controller,
                  autofocus: true,
                  decoration:
                  const InputDecoration(hintText: 'Enter habit name'),
                ),
                const SizedBox(height: 20),
                const Text("Choose an image:"),
                const SizedBox(height: 12),

                // Row 1
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/water.png'),
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/walk.png'),
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/sleep.png'),
                  ],
                ),

                const SizedBox(height: 12),

                // Row 2
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/exercise.png'),
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/stretch.png'),
                    _imageOption(setStateDialog,
                        selectedImage: selectedImageGlobal,
                        path: 'assets/study.png'),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (_controller.text.trim().isEmpty) return;

                  setState(() {
                    _habits.add(Habit(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: _controller.text.trim(),
                      image: selectedImageGlobal,
                    ));
                  });

                  Navigator.pop(context);
                },
                child: const Text("Add"),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _imageOption(Function setStateDialog,
      {required String selectedImage, required String path}) {
    return GestureDetector(
      onTap: () {
        setStateDialog(() {
          // Update the real selectedImage variable
          selectedImageGlobal = path;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(
            color: selectedImageGlobal == path ? Colors.green : Colors.transparent,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Image.asset(
          path,
          width: 50,
          height: 50,
        ),
      ),
    );
  }


  void _clearCompleted() {
    setState(() {
      _habits.removeWhere((h) => h.done);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: const Text(
                "Menu",
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
            ),
            ListTile(
              title: const Text("Healthy Tips"),
              leading: const Icon(Icons.lightbulb),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TipsPage()),
                );
              },
            )
          ],
        ),
      ),

      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Healthy Habits Tracker"),
            Text(
              "${_habits.where((h) => h.done).length} of ${_habits.length} completed",
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            )
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: "Clear completed",
            onPressed: _habits.any((h) => h.done) ? _clearCompleted : null,
          )
        ],
      ),

      body: _habits.isEmpty
          ? const Center(
        child: Text(
          "No habits yet. Tap + to add one.",
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: _habits.length,
        itemBuilder: (context, index) {
          final habit = _habits[index];
          return Dismissible(
            key: ValueKey(habit.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              color: Colors.red,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) {
              setState(() => _habits.removeAt(index));
            },
            child: CheckboxListTile(
              value: habit.done,
              onChanged: (v) => _toggleDone(habit, v),
              title: Text(habit.title),
              controlAffinity: ListTileControlAffinity.leading,
              secondary: Image.asset(
                habit.image,
                width: 50,
                height: 50,
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
