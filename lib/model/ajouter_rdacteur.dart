import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}


class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _specialiteController = TextEditingController();

  
  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    foregroundColor: Colors.white,
    backgroundColor: Colors.pink,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  );

  void _afficherSuccesDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Succès"),
          content: const Text("Le rédacteur a été ajouté avec succès à Firestore!"),
          actions: <Widget>[
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
                _nomController.clear();
                _specialiteController.clear();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _ajouterRedacteur() async {

    if (_formKey.currentState!.validate()) {
      try {
        final String nom = _nomController.text.trim();
        final String specialite = _specialiteController.text.trim();

        await FirebaseFirestore.instance.collection('redacteurs').add({
          'nom': nom,
          'specialite': specialite,
          'dateAjout': FieldValue.serverTimestamp(), 
        });

        print("Rédacteur ajouté: Nom=$nom, Spécialité=$specialite");
        _afficherSuccesDialog();

      } catch (e) {
       
        print("Erreur lors de l'ajout du rédacteur: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Échec de l'ajout du rédacteur: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'applications
      appBar: AppBar(
        title: const Text("Ajouter un Rédacteur"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // Clé globale pour la validation
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Champ de texte pour le Nom
              TextFormField(
                controller: _nomController, // Contrôleur
                decoration: InputDecoration(
                  labelText: 'Nom du Rédacteur',
                  hintText: 'Entrez le nom complet du rédacteur',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le nom du rédacteur.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Champ de texte pour la Spécialité
              TextFormField(
                controller: _specialiteController, // Contrôleur
                decoration: InputDecoration(
                  labelText: 'Spécialité',
                  hintText: 'Ex: Technologie, Santé, Sport',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  prefixIcon: const Icon(Icons.star),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer la spécialité du rédacteur.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),

              // Bouton d'ajout
              ElevatedButton(
                style: stylebouton, // Style du bouton
                onPressed: _ajouterRedacteur, // Appel de la méthode
                child: const Text('Ajouter le Rédacteur'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Assurez-vous de disposer des contrôleurs dans la méthode dispose()
  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }
}