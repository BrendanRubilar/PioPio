import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';
import 'dart:math'; //This is to calculate the minimum amount of pages.

import '../models/bird_detail_model.dart';
import '../templates/search_screen_template.dart';
import '../widgets/generic_search_item.dart';
import 'bird_detail_screen.dart';

class BirdEncyclopediaScreen extends StatefulWidget {
  const BirdEncyclopediaScreen({super.key});

  @override
  State<BirdEncyclopediaScreen> createState() => _BirdEncyclopediaScreenState();
}

class _BirdEncyclopediaScreenState extends State<BirdEncyclopediaScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  List<BirdDetailResult> _allBirds = [];
  List<BirdDetailResult> _filteredBirds = [];

  int _currentPage = 0;
  final int _itemsPerPage = 6; //Max number of birds per page.

  @override
  void initState() {
    super.initState();
    _loadBirdsFromCsv();
  }

  Future<void> _loadBirdsFromCsv() async {
    try {
      final rawCsvData = await rootBundle.loadString(
        'lib/Birds/reduced_taxonomy.csv',
      );
      List<List<dynamic>> csvTable = const CsvToListConverter().convert(
        rawCsvData,
      );

      final csvRows = csvTable.sublist(1);

      final birds = csvRows.map((row) {
        return BirdDetailResult(
          scientificName: row[0].toString(),
          commonName: row[1].toString(),
          speciesCode: row[2].toString(),
          speciesImg: row[6].toString(),
          speciesData: row[7].toString(),
          filename: '',
          confidence: null,
          lat: 0.0,
          lon: 0.0,
          date: null,
          error: false,
        );
      }).toList();

      setState(() {
        _allBirds = birds;
        _filteredBirds = birds;
        _isLoading = false;
      });
    } catch (e) {
      print("Error al cargar el CSV: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _handleSearch(String query) {
    setState(() {
      //Reset the page number when searching.
      _currentPage = 0;

      if (query.isEmpty) {
        _filteredBirds = _allBirds;
      } else {
        _filteredBirds = _allBirds
            .where(
              (bird) =>
                  (bird.commonName ?? '').toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  bird.scientificName.toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_allBirds.isEmpty) {
      return const Center(child: Text('No se pudieron cargar las aves.'));
    }

    //Calculate the total number of pages and aproximate upwards.
    final int totalPages = (_filteredBirds.length / _itemsPerPage).ceil();

    //Define boundaries for the current page.
    final int startIndex = _currentPage * _itemsPerPage;
    final int endIndex = min(startIndex + _itemsPerPage, _filteredBirds.length);

    // Obtain only the birds of this page. If the list is empty, the sublist will be empty as well.
    final List<BirdDetailResult> currentPageBirds = _filteredBirds.isEmpty
        ? []
        : _filteredBirds.sublist(startIndex, endIndex);

    return SearchScreenTemplate(
      searchHint: 'Buscar en la enciclopedia...',
      searchController: _searchController,
      onSearchChanged: _handleSearch,

      itemCount: _filteredBirds.isEmpty ? 0 : currentPageBirds.length + 1,

      itemBuilder: (context, index) {
        if (index == currentPageBirds.length) {
          return _buildPaginationControls(totalPages);
        }

        final bird = currentPageBirds[index];
        return GenericSearchItem(
          leftContent: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                bird.speciesImg ?? 'assets/logo.png',
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Image.asset('assets/logo.png', width: 60),
              ),
            ),
          ),
          rightContent: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                bird.commonName ?? bird.scientificName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                bird.scientificName,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BirdDetailScreen(bird: bird),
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
          //Previous button.
          ElevatedButton.icon(
            onPressed: _currentPage > 0
                ? () {
                    setState(() {
                      _currentPage--;
                    });
                  }
                : null, //Null if we're in the first page.
            icon: const Icon(Icons.arrow_back_ios, size: 16),
            label: const Text("Anterior"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),

          //Current page text.
          Text(
            "Página ${_currentPage + 1} de ${totalPages == 0 ? 1 : totalPages}",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: [Shadow(blurRadius: 2, color: Colors.black)],
            ),
          ),

          ElevatedButton.icon(
            //Next button.
            //Directionality.rtl to set the icon at the right of the text.
            onPressed: _currentPage < totalPages - 1
                ? () {
                    setState(() {
                      _currentPage++;
                    });
                  }
                : null, //Null if we're in the last page.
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
