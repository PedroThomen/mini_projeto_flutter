import 'dart:io';

import 'package:bd_alunos/database/database_helper.dart';
import 'package:bd_alunos/models/note_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() =>
      _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final db = DatabaseHelper();

  final controller =
      TextEditingController();

  List<Note> notes = [];

  String? image;

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future loadNotes() async {
    notes = await db.getNotes();
    setState(() {});
  }

  Future pickImage() async {
    final picker = ImagePicker();

    final file =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (file != null) {
      image = file.path;
      setState(() {});
    }
  }

  Future save() async {
    if (controller.text.isEmpty) return;

    await db.insertNote(
      Note(
        text: controller.text,
        image: image,
      ),
    );

    controller.clear();

    image = null;

    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 4,
              decoration:
                  const InputDecoration(
                hintText: 'Digite algo',
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton(
                  onPressed: pickImage,
                  child: const Text(
                    'Imagem',
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: save,
                  child: const Text(
                    'Salvar',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder:
                    (context, index) {
                  final note = notes[index];

                  return Card(
                    child: Padding(
                      padding:
                          const EdgeInsets.all(
                        10,
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(note.text),
                          if (note.image !=
                              null)
                            Image.file(
                              File(
                                note.image!,
                              ),
                              height: 120,
                            ),
                          Align(
                            alignment:
                                Alignment
                                    .centerRight,
                            child: IconButton(
                              onPressed:
                                  () async {
                                await db
                                    .deleteNote(
                                  note.id!,
                                );

                                loadNotes();
                              },
                              icon: const Icon(
                                Icons.delete,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}