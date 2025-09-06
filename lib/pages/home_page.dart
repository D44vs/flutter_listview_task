import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  // Lista de usuarios de ejemplo
  final List<Map<String, String>> users = [
    {"name": "Carlos", "email": "carlos@mail.com"},
    {"name": "María", "email": "maria@mail.com"},
    {"name": "Lucía", "email": "lucia@mail.com"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Usuarios")),
      body: ListView(
        children: users.map((user) {
          return Column(
            children: [
              Text(user["name"]!, style: TextStyle(fontSize: 18)),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileScreen(user: user),
                    ),
                  );
                },
                child: Text("Ver perfil"),
              ),
              Divider(),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final Map<String, String> user;

  ProfileScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Perfil de ${user["name"]}")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Nombre: ${user["name"]}", style: TextStyle(fontSize: 20)),
            Text("Email: ${user["email"]}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
