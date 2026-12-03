import 'package:flutter/material.dart';

class AddNoteScreen extends StatelessWidget {
  final Function(String, String) onSave;

  const AddNoteScreen({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "New Note",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: "Title",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: contentController,
            decoration: const InputDecoration(
              labelText: "Note",
              border: OutlineInputBorder(),
            ),
            maxLines: 5,
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Cancel"),
              ),

              const SizedBox(width: 10),

              ElevatedButton(
                onPressed: () {
                  if (titleController.text.trim().isEmpty) {
                    return;
                  }

                  onSave(titleController.text, contentController.text);

                  Navigator.pop(context);
                },
                child: const Text("Save Note"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
