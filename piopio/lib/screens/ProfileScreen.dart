import 'package:flutter/material.dart';
import 'SettingsScreen.dart';
import '../models/user_profile_model.dart';

class ProfileScreen extends StatefulWidget {
  // Si es null, asumimos que es el perfil logueado.
  // De lo contrario, es el perfil de otro usuario que estamos visitando.
  final String? visitedUserName;

  const ProfileScreen({super.key, this.visitedUserName});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  UserProfile? _userProfile;

  @override
  void initState() {
    super.initState();
    _fetchUserProfile();
  }

  // Lógica para obtener los datos del perfil (del segundo código)
  Future<void> _fetchUserProfile() async {
    final String targetUser =
        widget.visitedUserName ?? "CURRENT_USER_ID"; // Identificar qué usuario obtener.

    print("Simulando fetch al backend para el usuario: $targetUser");

    // Simular retraso de red
    await Future.delayed(const Duration(seconds: 1));

    final mockData = UserProfile(
      name: widget.visitedUserName ?? "Tu Nombre",
      username:
          "@${(widget.visitedUserName ?? 'tu_usuario').replaceAll(' ', '').toLowerCase()}",
      avatarUrl: 'assets/user.jpg', // Asset genérico
      statsBirds: (widget.visitedUserName != null) ? "12" : "23",
      statsRecordings: (widget.visitedUserName != null) ? "18" : "41",
      statsContrib: (widget.visitedUserName != null) ? "2" : "5",
      recentBirds: [
        {"name": "Zorzal Chileno", "img": "assets/zorzal.jpg"},
        {"name": "Tenca", "img": "assets/tenca.jpg"},
        // Si no es el perfil propio, mostramos menos historial por ejemplo
        if (widget.visitedUserName == null)
          {"name": "Chercán", "img": "assets/cherkan.jpg"},
      ],
    );

    if (mounted) {
      setState(() {
        _userProfile = mockData;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ----- APP BAR -----
      appBar: AppBar(
        title: Text(
          widget.visitedUserName != null ? "Perfil de Usuario" : "Mi Perfil",
        ),
        centerTitle: true,
        actions: [
          // Solo mostramos el botón de configuración si es nuestro propio perfil
          if (widget.visitedUserName == null)
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                // Lógica de navegación del primer código
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
        ],
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // Indicador de carga
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ----- USER INFO (Dinámico) -----
                  CircleAvatar(
                    radius: 50,
                    // Usa el dato del perfil obtenido
                    backgroundImage: AssetImage(_userProfile!.avatarUrl),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _userProfile!.name, // Nombre dinámico
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _userProfile!.username, // Username dinámico
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  // ----- STATS BOX (Dinámico) -----
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatItem(
                          value: _userProfile!.statsBirds, // Valor dinámico
                          label: "Aves\nidentificadas",
                        ),
                        _StatItem(
                          value: _userProfile!.statsRecordings, // Valor dinámico
                          label: "Grabaciones",
                        ),
                        _StatItem(
                          value: _userProfile!.statsContrib, // Valor dinámico
                          label: "Contribuciones",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ----- HISTORIAL DE AVES (Dinámico) -----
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

                  // Lista de aves recientes (generada dinámicamente)
                  ..._userProfile!.recentBirds.map(
                    (bird) => _BirdHistoryItem(
                      birdName: bird['name']!,
                      imagePath: bird['img']!,
                      onTap: () {
                        // Implementar acción al tocar, por ejemplo, navegar a la pantalla del ave
                        print("Tocado: ${bird['name']}");
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

// ----------------------------------------------------
// WIDGETS AUXILIARES (Tomados del primer código)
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