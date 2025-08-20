import 'package:flutter/material.dart';
import 'package:login/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(onPressed: (){
            auth.logout();
          }, icon: const Icon(Icons.logout)),
        ],
      ),
      body: const Center(child: Text("Bienvenido!"),),
    );
  }
}