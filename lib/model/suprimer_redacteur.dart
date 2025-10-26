import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  final String redacteurId;
  final String redacteurNom;

  SupprimerRedacteurPage({
    super.key,
    required this.redacteurId,
    required this.redacteurNom,
  });

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final ButtonStyle _supprimerButtonStyle = const ButtonStyle(
    backgroundColor: MaterialStatePropertyAll(Colors.red),
    foregroundColor: MaterialStatePropertyAll(Colors.white),
    padding: MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
    textStyle: MaterialStatePropertyAll(TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  );

  Future<void> _supprimerRedacteur(BuildContext context) async {
    try {
      await _firestore.collection('redacteurs').doc(redacteurId).delete();
      _afficherSuppressionSuccesDialog(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Échec de la suppression: $e")),
      );
    }
  }

  void _afficherSuppressionSuccesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Suppression Réussie"),
          content: Text("Le rédacteur '$redacteurNom' a été supprimé définitivement."),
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
        title: const Text("Confirmer Suppression"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Icon(Icons.warning_amber_rounded, color: Colors.pink, size: 80),
            const SizedBox(height: 20),
            Text(
              'Êtes-vous sûr de vouloir supprimer le rédacteur :',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 10),
            Text(
              redacteurNom,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: _supprimerButtonStyle,
              onPressed: () => _supprimerRedacteur(context),
              child: const Text('Supprimer le Rédacteur'),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
