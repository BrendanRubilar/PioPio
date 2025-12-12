import 'package:flutter/material.dart';
import 'dart:math';
import '../templates/search_screen_template.dart';
import '../widgets/generic_search_item.dart';
import 'ProfileScreen.dart';

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key});

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  //Placeholder users.
  final List<String> _users = [
    'John Pork',
    'Kasane Teto',
    'Paula Parra',
    'George Santis',
    'Barack Obama',
    'Adodo Adodes',
    'Balatro Argomedo',
    'Mirro 500',
    'Gary Oak',
    'Tomek Konk',
    'Aquiles Bailo',
    'Manuel Rodriguez',
    'Joe Biden',
    'Kronk del Colo',
    'Puchala Lesera',
  ];

  List<String> _filteredUsers = [];
  int _currentPage = 0;
  final int _itemsPerPage = 6;

  @override
  void initState() {
    super.initState();
    _filteredUsers = _users;
  }

  void _handleSearch(String query) {
    setState(() {
      _currentPage = 0;

      if (query.isEmpty) {
        _filteredUsers = _users;
      } else {
        _filteredUsers = _users
            .where((user) => user.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final int totalPages = (_filteredUsers.length / _itemsPerPage).ceil();
    final int startIndex = _currentPage * _itemsPerPage;
    final int endIndex = min(startIndex + _itemsPerPage, _filteredUsers.length);
    final List<String> currentUsers = _filteredUsers.isEmpty
        ? []
        : _filteredUsers.sublist(startIndex, endIndex);

    return SearchScreenTemplate(
      searchHint: 'Search users...',
      searchController: _searchController,
      onSearchChanged: _handleSearch,
      itemCount: _filteredUsers.isEmpty ? 0 : currentUsers.length + 1,
      itemBuilder: (context, index) {
        if (index == currentUsers.length) {
          return _buildPaginationControls(totalPages);
        }
        final userName = currentUsers[index];

        return GenericSearchItem(
          leftContent: const Icon(
            Icons.person_outline,
            size: 40,
            color: Colors.black87,
          ),
          rightContent: Text(userName, style: const TextStyle(fontSize: 18)),

          onTap: () {
            //We navigate to the tapped user's profile.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  visitedUserName: userName, //Hand name for fetching.
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPaginationControls(int totalPages) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton.icon(
            onPressed: _currentPage > 0
                ? () {
                    setState(() {
                      _currentPage--;
                    });
                  }
                : null,
            icon: const Icon(Icons.arrow_back_ios, size: 16),
            label: const Text("Anterior"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),

          Text(
            "Página ${_currentPage + 1} de ${totalPages == 0 ? 1 : totalPages}",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: [Shadow(blurRadius: 2, color: Colors.black)],
            ),
          ),

          ElevatedButton.icon(
            onPressed: _currentPage < totalPages - 1
                ? () {
                    setState(() {
                      _currentPage++;
                    });
                  }
                : null,
            icon: const Icon(Icons.arrow_forward_ios, size: 16),
            label: const Text("Siguiente"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
