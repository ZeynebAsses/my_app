
import 'package:flutter/material.dart';

void main() {//point d entree de l app
  runApp(const MyApp()); //elle demmarre l'app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  //elle renvoie la structure de l app 
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page de Connexion',
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {//page de connexion
  const LoginPage({super.key});//constructeur

  @override
  State<LoginPage> createState() => _LoginPageState();//cree l etat de la page
}

class _LoginPageState extends State<LoginPage> {
  // Les contrôleurs pour récupérer le texte entré par l'utilisateur
  final TextEditingController nameController = TextEditingController();//controleur pour le nom
  final TextEditingController emailController = TextEditingController();

  void _login() {
    final name = nameController.text;
    final email = emailController.text;

    // Affiche dans la console (pour tester)
    debugPrint('Nom: $name');
    debugPrint('Email: $email');

    // Tu peux ajouter ici une navigation ou une vérification
    ScaffoldMessenger.of(context).showSnackBar(//affiche un message
      SnackBar(
        content: Text('Bienvenue, $name 👋'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {//construit l interface utilisateur
    return Scaffold(//structure de base de l app
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Connexion'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Champ Nom
            TextField(//champ de texte pour le nom
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),

            // Champ Email
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 30),

            // Bouton Se connecter
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.blue,
                ),
                child: const Text(
                  'Se connecter',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
