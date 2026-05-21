import 'package:flutter/material.dart';
import 'package:pw1/uikit/search_field.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/feature/places/presentation/widgets/place_card.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Данные для карточек
  final List<Map<String, dynamic>> _places = [
    {
      'imageUrl': 'assets/images/places/hermitage.jpg',
      'category': 'музей',
      'title': 'Эрмитаж',
      'description': 'Главный музей Санкт-Петербурга, один из крупнейших художественных музеев мира.',
      'isFavorite': false,
    },
    {
      'imageUrl': 'assets/images/places/four_seasons.jpeg',
      'category': 'отель',
      'title': 'Four Seasons Moscow',
      'description': 'Роскошный отель в центре Москвы с видом на Красную площадь.',
      'isFavorite': true,
    },
    {
      'imageUrl': 'assets/images/places/gorky_park.jpg',
      'category': 'особое место',
      'title': 'Парк Горького',
      'description': 'Центральный парк культуры и отдыха, любимое место москвичей.',
      'isFavorite': false,
    },
  ];

  void _onSearchChanged(String value) {
    print('Текст: $value');
  }

  void _onFilterTap() {
    print('Фильтр нажат');
  }

  void _toggleFavorite(int index) {
    setState(() {
      _places[index]['isFavorite'] = !_places[index]['isFavorite'];
    });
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
                child: ListView.builder(
                  itemCount: _places.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: PlaceCard(
                        imageUrl: _places[index]['imageUrl'],
                        category: _places[index]['category'],
                        title: _places[index]['title'],
                        description: _places[index]['description'],
                        isFavorite: _places[index]['isFavorite'],
                        onFavoriteTap: () => _toggleFavorite(index),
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