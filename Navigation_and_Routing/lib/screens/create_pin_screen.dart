import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/custom_text_field.dart';

class CreatePinScreen extends StatefulWidget {
  const CreatePinScreen({super.key});

  @override
  State<CreatePinScreen> createState() => _CreatePinScreenState();
}

class _CreatePinScreenState extends State<CreatePinScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _descController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vibe Pin publié avec succès !')),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un Vibe')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextField(
                controller: _titleController,
                label: 'Titre',
                validator: (val) =>
                    val == null || val.isEmpty ? 'Veuillez entrer un titre' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _imageUrlController,
                label: "URL de l'image",
                validator: (val) {
                  if (val == null || val.isEmpty) return "Veuillez entrer une URL";
                  if (!val.startsWith('http')) return "URL invalide";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _descController,
                label: 'Description',
                maxLines: 3,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Entrez une description';
                  if (val.length < 10) return 'Au moins 10 caractères requis';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Publier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}