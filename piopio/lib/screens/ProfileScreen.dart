import 'package:flutter/material.dart';
import '../models/user_profile_model.dart';

class ProfileScreen extends StatefulWidget {
  //If it's null, we assume its the logged profile. Otherwise, its the profile of another user we're visiting.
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

  Future<void> _fetchUserProfile() async {
    //Backend fetch function.
    final String targetUser =
        widget.visitedUserName ??
        "CURRENT_USER_ID"; //Identify which user to fetch.

    print("Simulando fetch al backend para el usuario: $targetUser");

    //Simulate network delay to give our poor little baby time to breathe.
    await Future.delayed(const Duration(seconds: 1));

    //Backend call I suppose.
    //final response = await dio.get('https://piopioapi.onrender.com/users/$targetUser');
    //final data = UserProfile.fromJson(response.data);

    final mockData = UserProfile(
      name: widget.visitedUserName ?? "Tu Nombre",
      username:
          "@${(widget.visitedUserName ?? 'tu_usuario').replaceAll(' ', '').toLowerCase()}",
      avatarUrl: 'assets/user.jpg', //Generic assets for the moment.
      statsBirds: (widget.visitedUserName != null) ? "12" : "23", //Test data.
      statsRecordings: "5",
      statsContrib: "0",
      recentBirds: [
        {"name": "Zorzal Chileno", "img": "assets/zorzal.jpg"},
        {"name": "Tenca", "img": "assets/tenca.jpg"},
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
      appBar: AppBar(
        title: Text(
          widget.visitedUserName != null ? "Perfil de Usuario" : "Mi Perfil",
        ),
        centerTitle: true,
        actions: [
          //We only show the configuration button if its our own profile, for obvious reasons...
          if (widget.visitedUserName == null)
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(_userProfile!.avatarUrl),
                  ),
                  const SizedBox(height: 16),

                  //Dynamic Name and Username.
                  Text(
                    _userProfile!.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _userProfile!.username,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  //Dynamic Stats box.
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
                          value: _userProfile!.statsBirds,
                          label: "Aves\nidentificadas",
                        ),
                        _StatItem(
                          value: _userProfile!.statsRecordings,
                          label: "Grabaciones",
                        ),
                        _StatItem(
                          value: _userProfile!.statsContrib,
                          label: "Contribuciones",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  //Dynamic history.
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

                  //Create list with the data.
                  ..._userProfile!.recentBirds.map(
                    (bird) => _BirdHistoryItem(
                      birdName: bird['name']!,
                      imagePath: bird['img']!,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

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
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
        child: Image.asset(imagePath, width: 55, height: 55, fit: BoxFit.cover),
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
