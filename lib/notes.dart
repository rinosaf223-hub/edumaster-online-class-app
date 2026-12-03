import 'package:firstproject/add_note_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Note {
  String title;
  String content;

  Note({required this.title, required this.content});

  // Convert a Note into a simple Map, so it can be saved as text
  Map<String, dynamic> toJson() => {'title': title, 'content': content};

  // Convert saved text back into a Note object
  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(title: json['title'], content: json['content']);
  }
}

class NotesApp extends StatefulWidget {
  const NotesApp({super.key});

  @override
  State<NotesApp> createState() => _NotesAppState();
}

class _NotesAppState extends State<NotesApp> {
  List<Note> notes = [];
  Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> noteStrings = notes
        .map((note) => jsonEncode(note.toJson()))
        .toList();
    await prefs.setStringList('notes', noteStrings);
  }

  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? noteStrings = prefs.getStringList('notes');

    if (noteStrings != null) {
      setState(() {
        notes = noteStrings
            .map((str) => Note.fromJson(jsonDecode(str)))
            .toList();
      });
    }
  }

  void addNote(String title, String content) {
    setState(() {
      notes.add(Note(title: title, content: content));
    });
    saveNotes(); // save immediately after adding
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });

    saveNotes();
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 125, 143, 224),
                Color.fromARGB(255, 132, 93, 172),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          child: notes.isEmpty
              ? const Center(
                  child: Text(
                    "No notes yet. Tap + to add one.",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(
                          note.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Text(
                          note.content,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            deleteNote(index);
                          },
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(child: AddNoteScreen(onSave: addNote));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
