import 'package:flutter/material.dart';
import 'SettingsScreen.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ----- APP BAR -----
      appBar: AppBar(
        title: const Text("Perfil"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),

      // ----- BODY -----
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ----- USER INFO -----
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/user.jpg'),
            ),
            const SizedBox(height: 16),
            const Text(
              "Nombre del Usuario",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "@usuario",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // ----- STATS BOX -----
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _StatItem(
                    value: "23",
                    label: "Aves\nidentificadas",
                  ),
                  _StatItem(
                    value: "41",
                    label: "Grabaciones",
                  ),
                  _StatItem(
                    value: "5",
                    label: "Contribuciones",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ----- HISTORIAL DE AVES -----
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Historial de aves",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Lista de aves recientes (ejemplos)
            _BirdHistoryItem(
              birdName: "Zorzal Chileno",
              imagePath: "assets/zorzal.jpg",
              onTap: () {},
            ),
            _BirdHistoryItem(
              birdName: "Tenca",
              imagePath: "assets/tenca.jpg",
              onTap: () {},
            ),
            _BirdHistoryItem(
              birdName: "Chercán",
              imagePath: "assets/cherkan.jpg",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// WIDGETS AUXILIARES
// ----------------------------------------------------

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

class _BirdHistoryItem extends StatelessWidget {
  final String birdName;
  final String imagePath;
  final VoidCallback onTap;

  const _BirdHistoryItem({
    required this.birdName,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 6),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imagePath,
          width: 55,
          height: 55,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        birdName,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
