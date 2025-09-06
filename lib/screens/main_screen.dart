import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final displayName = user?.displayName;
    final email = user?.email;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Главное меню"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
          )
        ],
      ),
      body: Center(
        child: Text(
          "Добро пожаловать, ${displayName ?? email ?? 'Игрок'}!",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
