import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ModifierRedacteurPage extends StatefulWidget {
  
  final String redacteurId;
  final Map<String, dynamic> redacteurData;

  const ModifierRedacteurPage({
    super.key,
    required this.redacteurId,
    required this.redacteurData,
  });

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late TextEditingController _nomController;
  late TextEditingController _specialiteController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    _nomController = TextEditingController(text: widget.redacteurData['nom'] as String? ?? '');
    _specialiteController = TextEditingController(text: widget.redacteurData['specialite'] as String? ?? '');
  }

  Future<void> _enregistrerModifications() async {
    if (_formKey.currentState!.validate()) {
      try {
        final String nouveauNom = _nomController.text.trim();
        final String nouvelleSpecialite = _specialiteController.text.trim();

        final Map<String, dynamic> modifications = {
          'nom': nouveauNom,
          'specialite': nouvelleSpecialite,
          'dateModification': FieldValue.serverTimestamp(),
        };

        await _firestore
            .collection('redacteurs')
            .doc(widget.redacteurId)
            .update(modifications);

        _afficherSuccesDialog();

      } catch (e) {
        print("Erreur lors de la modification du rédacteur: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Échec de la modification: $e")),
        );
      }
    }
  }

  void _afficherSuccesDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Modification Réussie"),
          content: const Text("Les informations du rédacteur ont été mises à jour."),
          actions: <Widget>[
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(true); 
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier Rédacteur"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(
                  labelText: 'Nom du Rédacteur',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                validator: (value) => value!.isEmpty ? 'Le nom est requis.' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _specialiteController,
                decoration: InputDecoration(
                  labelText: 'Spécialité',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                  prefixIcon: const Icon(Icons.auto_stories),
                ),
                validator: (value) => value!.isEmpty ? 'La spécialité est requise.' : null,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: _enregistrerModifications,
                child: const Text('Enregistrer les Modifications'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }
}
