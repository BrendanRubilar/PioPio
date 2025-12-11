import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _sectionTitle(String title) => Container(
        width: double.infinity,
        color: Colors.grey.shade200,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: ListView(
        children: [
          _sectionTitle('Cuenta'),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            onTap: () {},
          ),
          _sectionTitle('Preferencias'),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Modo oscuro'),
            value: false,
            onChanged: (v) {},
          ),
          SwitchListTile(
            secondary: const Icon(Icons.accessibility_new),
            title: const Text('Accesibilidad'),
            value: false,
            onChanged: (v) {},
          ),
          _sectionTitle('Otros'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Información'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
