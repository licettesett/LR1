import 'package:flutter/material.dart';
import 'package:pw1/uikit/search_field.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/feature/places/presentation/widgets/place_card.dart';
import 'package:pw1/feature/places/presentation/screens/place_detail_screen.dart';
import 'package:pw1/feature/filter/presentation/screens/filter_screen.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  final List<Map<String, dynamic>> _places = [
    {
      'imageUrl': 'assets/images/places/hermitage/hermitage_1.jpg',
      'category': 'музей',
      'categoryId': 'museum',
      'title': 'Эрмитаж',
      'description': 'Главный музей Санкт-Петербурга, один из крупнейших художественных музеев мира.',
      'status': 'открыто 10:00-18:00',
      'isFavorite': false,
    },
    {
      'imageUrl': 'assets/images/places/four_seasons/four_seasons_1.jpeg',
      'category': 'отель',
      'categoryId': 'hotel',
      'title': 'Four Seasons Moscow',
      'description': 'Роскошный отель в центре Москвы с видом на Красную площадь.',
      'status': 'открыто 24/7',
      'isFavorite': true,
    },
    {
      'imageUrl': 'assets/images/places/gorky_park/gorky_park_1.jpg',
      'category': 'особое место',
      'categoryId': 'special',
      'title': 'Парк Горького',
      'description': 'Центральный парк культуры и отдыха, любимое место москвичей.',
      'status': 'открыто 09:00-22:00',
      'isFavorite': false,
    },
  ];

  Set<String> _selectedFilterCategories = {};
  RangeValues? _selectedDistance;

  List<Map<String, dynamic>> get _filteredPlaces {
    return _places.where((place) {
      if (_selectedFilterCategories.isNotEmpty) {
        if (!_selectedFilterCategories.contains(place['categoryId'])) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  void _toggleFavoriteForPlace(Map<String, dynamic> place) {
    setState(() {
      place['isFavorite'] = !place['isFavorite'];
    });
  }

  void _openDetailForPlace(Map<String, dynamic> place) {
    final originalIndex = _places.indexWhere((p) => p['title'] == place['title']);
    
    List<String> images;
    
    switch (originalIndex) {
      case 0:
        images = [
          'assets/images/places/hermitage/hermitage_1.jpg',
          'assets/images/places/hermitage/hermitage_2.jpg',
          'assets/images/places/hermitage/hermitage_3.jpg',
        ];
        break;
      case 1:
        images = [
          'assets/images/places/four_seasons/four_seasons_1.jpeg',
          'assets/images/places/four_seasons/four_seasons_2.jpg',
          'assets/images/places/four_seasons/four_seasons_3.jpeg',
        ];
        break;
      case 2:
        images = [
          'assets/images/places/gorky_park/gorky_park_1.jpg',
          'assets/images/places/gorky_park/gorky_park_2.jpg',
          'assets/images/places/gorky_park/gorky_park_3.jpg',
        ];
        break;
      default:
        images = [place['imageUrl']];
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlaceDetailScreen(
          title: place['title'],
          category: place['category'],
          status: place['status'],
          description: place['description'],
          imageUrls: images,
        ),
      ),
    );
  }

  void _onSearchChanged(String value) {
    print('Текст: $value');
  }

  void _onFilterTap() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FilterScreen(
          allPlaces: _places,
          selectedCategories: _selectedFilterCategories,  // передаем текущие
          selectedDistance: _selectedDistance,             // передаем текущие
        ),
      ),
    );
    
    if (result != null) {
      setState(() {
        _selectedFilterCategories = Set<String>.from(result['categories']);
        _selectedDistance = result['distance'];
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Список\nинтересных мест',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              SearchField(
                controller: _searchController,
                onFilterTap: _onFilterTap,
                onChanged: _onSearchChanged,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _filteredPlaces.isEmpty
                    ? const Center(
                        child: Text(
                          'Мест по фильтрам не найдено',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontSize: 16,
                            color: AppColors.secondary2,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredPlaces.length,
                        itemBuilder: (context, index) {
                          final place = _filteredPlaces[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: PlaceCard(
                              imageUrl: place['imageUrl'],
                              category: place['category'],
                              title: place['title'],
                              description: place['description'],
                              isFavorite: place['isFavorite'],
                              onFavoriteTap: () => _toggleFavoriteForPlace(place),
                              onTap: () => _openDetailForPlace(place),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}