import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/login_utilities.dart';

class LoginOptionsScreen extends StatelessWidget {
  const LoginOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ingresar')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bienvenido a Piopio',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () async {
                  if (FirebaseAuth.instance.currentUser == null) {
                    await signInWithGoogle();
                  } else {
                    await signOut();
                  }
                },
                icon: const Icon(Icons.login),
                label: const Text('Continuar con Google'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.grey),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: () {},
                child: const Text('Crear cuenta'),
              ),
            ),
            const SizedBox(height: 16),
            StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                final user = snapshot.data;
                if (user == null) {
                  return const Text("Please log in...");
                } else {
                  return Text("${user.displayName} ${user.email}");
                }
              }
            ),
          ],
        ),
      ),
    );
  }
}
