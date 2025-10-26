import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:projetfirebase/model/modifier_redacteur.dart';
import 'package:projetfirebase/model/suprimer_redacteur.dart';

class RedacteurInfo extends StatefulWidget {
  const RedacteurInfo({super.key});

  @override
  State<RedacteurInfo> createState() => _RedacteurInfoState();
}

class _RedacteurInfoState extends State<RedacteurInfo> {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Informations des Rédacteurs',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.pink,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection('redacteurs').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Erreur lors du chargement des données.'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          final redacteurs = snapshot.data!.docs;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView.builder(
              itemCount: redacteurs.length,
              itemBuilder: (context, index) {
                final redacteur = redacteurs[index];
                final nom = redacteur['nom'] ?? 'Sans nom';
                final specialite = redacteur['specialite'] ?? 'Non précisée';
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(nom),
                    subtitle: Text(specialite),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit,),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ModifierRedacteurPage(
                                  redacteurId: redacteur.id,
                                  redacteurData: redacteur.data() as Map<String, dynamic>,
                                ),
                              ),
                            );
                          },
                        ),

                        IconButton(
                          icon: const Icon(Icons.delete,),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SupprimerRedacteurPage(
                                  redacteurId: redacteur.id, redacteurNom: '',
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

