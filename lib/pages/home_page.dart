import 'package:bd_alunos/database/database_helper.dart';
import 'package:bd_alunos/models/contact_model.dart';
import 'package:bd_alunos/pages/add_contact_page.dart';
import 'package:bd_alunos/pages/notes_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final db = DatabaseHelper();

  List<Contact> contacts = [];

  int page = 0;

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future loadContacts() async {
    contacts = await db.getContacts();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page == 0
          ? contactsPage()
          : const NotesPage(),
      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex: page,
        onTap: (value) {
          setState(() {
            page = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Contatos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.note),
            label: 'Notas',
          ),
        ],
      ),
    );
  }

  Widget contactsPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contatos'),
        backgroundColor:
            Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: contacts.isEmpty
          ? const Center(
              child: Text(
                'Nenhum contato',
              ),
            )
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder:
                  (context, index) {
                final c = contacts[index];

                return ListTile(
                  title: Text(c.name),
                  subtitle: Text(c.phone),
                  trailing: Row(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          final result =
                              await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AddContactPage(
                                contact: c,
                              ),
                            ),
                          );

                          if (result ==
                              true) {
                            loadContacts();
                          }
                        },
                        icon: const Icon(
                          Icons.edit,
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          await db
                              .deleteContact(
                            c.id!,
                          );

                          loadContacts();
                        },
                        icon: const Icon(
                          Icons.delete,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: () async {
          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddContactPage(),
            ),
          );

          if (result == true) {
            loadContacts();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}