import 'package:bd_alunos/database/database_helper.dart';
import 'package:bd_alunos/models/contact_model.dart';
import 'package:flutter/material.dart';

class AddContactPage extends StatefulWidget {
  final Contact? contact;

  const AddContactPage({
    super.key,
    this.contact,
  });

  @override
  State<AddContactPage> createState() =>
      _AddContactPageState();
}

class _AddContactPageState
    extends State<AddContactPage> {
  final nameController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final db = DatabaseHelper();

  @override
  void initState() {
    super.initState();

    if (widget.contact != null) {
      nameController.text =
          widget.contact!.name;

      phoneController.text =
          widget.contact!.phone;
    }
  }

  Future save() async {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty) {
      return;
    }

    Contact c = Contact(
      id: widget.contact?.id,
      name: nameController.text,
      phone: phoneController.text,
    );

    if (widget.contact == null) {
      await db.insertContact(c);
    } else {
      await db.updateContact(c);
    }

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.contact == null
              ? 'Contato'
              : 'Editar',
        ),
        backgroundColor:
            Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration:
                  const InputDecoration(
                labelText: 'Nome',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: phoneController,
              decoration:
                  const InputDecoration(
                labelText: 'Telefone',
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                child: const Text('Salvar'),
              ),
            )
          ],
        ),
      ),
    );
  }
}