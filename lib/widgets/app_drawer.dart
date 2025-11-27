import 'package:flutter/material.dart';
import '../screens/settings_screen.dart'; 

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.person, size: 60, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  'Jugador 001',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  'email@ejemplo.com',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Inicio'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Perfil'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Ajustes'),
            onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  },
),

          ListTile(
            leading: Icon(Icons.info),
            title: Text('Acerca de la app'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

