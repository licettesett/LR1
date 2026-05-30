import 'package:flutter/material.dart';
import 'package:pw1/uikit/search_field.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';
import 'package:pw1/feature/places/presentation/widgets/place_card.dart';
import 'package:go_router/go_router.dart';
import 'package:pw1/navigation/app_router.dart';
import 'package:pw1/services/favorites_service.dart';
import 'package:pw1/services/filter_storage.dart';
import 'package:pw1/services/history_storage.dart';
import 'package:pw1/feature/search_history/search_history_screen.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FilterStorage _filterStorage = FilterStorage();
  final FavoritesService _favoritesService = FavoritesService();
  final HistoryStorage _historyStorage = HistoryStorage();
  
  bool _isLoading = true;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _places = [
    {
      'id': 1,
      'imageUrl': 'assets/images/places/hermitage/hermitage_1.jpg',
      'category': 'музей',
      'categoryId': 'museum',
      'title': 'Эрмитаж',
      'description': 'Главный музей Санкт-Петербурга, один из крупнейших художественных музеев мира.',
      'status': 'открыто 10:00-18:00',
      'isFavorite': false,
    },
    {
      'id': 2,
      'imageUrl': 'assets/images/places/four_seasons/four_seasons_1.jpeg',
      'category': 'отель',
      'categoryId': 'hotel',
      'title': 'Four Seasons Moscow',
      'description': 'Роскошный отель в центре Москвы с видом на Красную площадь.',
      'status': 'открыто 24/7',
      'isFavorite': true,
    },
    {
      'id': 3,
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
      if (_searchQuery.isNotEmpty) {
        final title = place['title'].toString().toLowerCase();
        if (!title.contains(_searchQuery.toLowerCase())) {
          return false;
        }
      }
      if (_selectedFilterCategories.isNotEmpty) {
        if (!_selectedFilterCategories.contains(place['categoryId'])) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  Future<void> _loadFavorites() async {
    for (var place in _places) {
      final isFav = await _favoritesService.isFavorite(place['id'] as int);
      place['isFavorite'] = isFav;
    }
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _toggleFavoriteForPlace(Map<String, dynamic> place) async {
    final newValue = !place['isFavorite'];
    if (mounted) {
      setState(() {
        place['isFavorite'] = newValue;
      });
    }
    await _favoritesService.saveFavorite(place['id'] as int, newValue);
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
        images = [place['imageUrl'] as String];
    }

    context.push(
      AppRouter.placeDetail,
      extra: {
        'placeId': place['id'],
        'isFavorite': place['isFavorite'],
        'title': place['title'],
        'category': place['category'],
        'status': place['status'],
        'description': place['description'],
        'imageUrls': images,
      },
    );
  }

  void _onSearchChanged(String value) {
    // Ничего не делаем при изменении
  }

  void _onSearchSubmitted(String value) async {
    if (value.trim().isNotEmpty) {
      await _historyStorage.addSearchQuery(value.trim());
      setState(() {
        _searchQuery = value.trim();
        _searchController.text = value.trim();
      });
    } else {
      setState(() {
        _searchQuery = '';
      });
    }
  }

  void _onHistorySelected(String query) {
    _searchController.text = query;
    setState(() {
      _searchQuery = query;
    });
  }

  void _onFilterTap() async {
    final result = await context.push(
      AppRouter.filter,
      extra: {
        'allPlaces': _places,
        'selectedCategories': _selectedFilterCategories,
        'selectedDistance': _selectedDistance,
      },
    );
    
    if (result != null && result is Map<String, dynamic>) {
      if (mounted) {
        setState(() {
          _selectedFilterCategories = Set<String>.from(result['categories'] as List<dynamic>);
          _selectedDistance = result['distance'] as RangeValues?;
        });
      }
      await _filterStorage.saveFilter(_selectedFilterCategories, _selectedDistance);
    }
  }

  Future<void> _loadFilters() async {
    final filterData = await _filterStorage.loadFilter();
    if (mounted) {
      setState(() {
        _selectedFilterCategories = filterData['categories'];
        _selectedDistance = filterData['distance'];
      });
    }
  }

  void _openSearchHistory() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SearchHistoryScreen(
          onQuerySelected: _onHistorySelected,
          onClose: () => Navigator.of(context).pop(),
        ),
      ),
    );
    
    if (result != null && result is String && result.trim().isNotEmpty) {
      await _historyStorage.addSearchQuery(result.trim());
      setState(() {
        _searchQuery = result.trim();
        _searchController.text = result.trim();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _loadFilters();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Список\nинтересных мест',
                style: AppTextStyles.title24.copyWith(
                  color: isDark ? AppColors.white : AppColors.main,
                ),
              ),
              const SizedBox(height: 16),
              SearchField(
                controller: _searchController,
                onFilterTap: _onFilterTap,
                onChanged: _onSearchChanged,
                onSubmitted: _onSearchSubmitted,
                onTap: _openSearchHistory,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredPlaces.isEmpty
                        ? Center(
                            child: Text(
                              _searchQuery.isNotEmpty || _selectedFilterCategories.isNotEmpty
                                  ? 'Мест по вашему запросу не найдено'
                                  : 'Введите запрос для поиска мест',
                              style: AppTextStyles.description14.copyWith(
                                color: AppColors.secondary2,
                              ),
                              textAlign: TextAlign.center,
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