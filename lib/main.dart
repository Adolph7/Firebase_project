import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:projetfirebase/model/ajouter_rdacteur.dart';
import 'package:projetfirebase/model/redacteur_info.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.pink
      ),
      title: 'MagazineInfos',
      home: PageAcceuil(),
    );
  }
}

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        leading: Builder(
          builder: (context) => IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(), 
          icon: Icon(Icons.menu, color: Colors.white,)
          )),

          title: Text('Magazine Infos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: (){}, 
              icon: Icon(Icons.search,color: Colors.white,)
            )
          ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.all(0),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.pink,
                border: BoxBorder.all(color: const Color.fromARGB(255, 108, 108, 108))
              ),
              child: Text('Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.start,
              ),
            ),
            ListTile(
              leading: Icon(Icons.add),
              title: Text('Ajouter un redacteur'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> AjoutRedacteurPage()));
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Information des redacteurs'),
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=> RedacteurInfo()));
              },
            ),
            ListTile(
              leading: Icon(Icons.power),
              title: Text('Log out'),
              onTap: () {
                
              },
            ),
          ],
        ),
      ),



      body: const Column(
        children: [
          Image(image: AssetImage('assets/images/magazine.jpg')
          ),
          PartieTitre(),
          PartieTexte(),
          PartieIcone(),
          PartieRubrique(),
        ],
      ),
    );
  }
}

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bienvenue au Magazine Infos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800
          ),
          ),
          Text('''Votre magazine numerique, votre source d'inspiration.''',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500
          ),)
        ],
      ),
    );
  }
}

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        '''Magazine infos est plus qu'un simple magazine d'informations. C'est votre passerelle vers le monde, une source inestimable de connaissances et d'actualités soigneusement sélectionnnées pour vous éclairer sur les enjeux modiaux, la culture, la science et même le divertissement(le jeux).
       '''),
    );
  }
}

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.phone, color: Colors.pink,),
                SizedBox(height: 5,),
                Text('tel'.toUpperCase(), 
                style: TextStyle(
                  color: Colors.pink
                ),
                )
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.mail, color: Colors.pink),
                SizedBox(height: 5,),
                Text('mail'.toUpperCase(),
                style: TextStyle(
                  color: Colors.pink
                ),)
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.share, color: Colors.pink),
                SizedBox(height: 5,),
                Text('partage'.toUpperCase(),
                style: TextStyle(
                  color: Colors.pink
                ),)
              ],
            ),
          )
        ],
      ),
      
    );
  }
}

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image(image: AssetImage('assets/images/anime1.jpg'),width: 150, height: 120,fit: BoxFit.fill,),
          ),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image(image: AssetImage('assets/images/anime2.jpg'),width: 150, height: 120,fit: BoxFit.fill,),
          )
        ],
      ),
    );
  }
}
