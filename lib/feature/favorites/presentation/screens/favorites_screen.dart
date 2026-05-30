import 'package:flutter/material.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';
import 'package:pw1/feature/favorites/presentation/widgets/favorite_card.dart';
import 'package:pw1/services/favorites_service.dart';

enum FavoriteTab { wantToVisit, visited }

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoriteTab _currentTab = FavoriteTab.wantToVisit;

  final FavoritesService _favoritesService = FavoritesService();
  List<Map<String, dynamic>> _favoritePlaces = [];
  bool _isLoading = true;

  // Данные для "Хочу посетить"
  final List<Map<String, dynamic>> _wantToVisit = [
    {
      'imageUrl': 'assets/images/places/hermitage/hermitage_1.jpg',
      'title': 'Эрмитаж',
      'plannedDate': 'Запланировано на 12 окт. 2020',
      'status': 'открыто 10:00-18:00',
    },
    {
      'imageUrl': 'assets/images/places/four_seasons/four_seasons_1.jpeg',
      'title': 'Four Seasons Moscow',
      'plannedDate': 'Запланировано на 15 нояб. 2020',
      'status': 'открыто 24/7',
    },
  ];

  // Данные для "Посетил"
  final List<Map<String, dynamic>> _visited = [
    {
      'imageUrl': 'assets/images/places/gorky_park/gorky_park_1.jpg',
      'title': 'Парк Горького',
      'plannedDate': 'Посещено 5 сент. 2020',
      'status': 'открыто 09:00-22:00',
    },
  ];

  void _deleteFromWantToVisit(int index) {
    setState(() {
      _wantToVisit.removeAt(index);
    });
  }

  void _deleteFromVisited(int index) {
    setState(() {
      _visited.removeAt(index);
    });
  }

  Future<void> _loadFavoritePlaces() async {
    // Здесь нужно будет получать места по ID из базы
    // Пока заглушка — покажем все места с isFavorite = true
    // В реальном проекте нужно хранить полные данные о месте
    _isLoading = false;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Заголовок "Избранное"
            const Center(
              child: Text(
                'Избранное',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 24 / 18,
                  color: AppColors.main,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Переключатель "Хочу посетить" / "Посетил"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _currentTab = FavoriteTab.wantToVisit;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _currentTab == FavoriteTab.wantToVisit
                                ? AppColors.secondary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Text(
                            'Хочу посетить',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              height: 18 / 14,
                              color: _currentTab == FavoriteTab.wantToVisit
                                  ? AppColors.white
                                  : AppColors.inactiveBlack,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _currentTab = FavoriteTab.visited;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _currentTab == FavoriteTab.visited
                                ? AppColors.secondary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Text(
                            'Посетил',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              height: 18 / 14,
                              color: _currentTab == FavoriteTab.visited
                                  ? AppColors.white
                                  : AppColors.inactiveBlack,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Список карточек
            Expanded(
              child: _currentTab == FavoriteTab.wantToVisit
                  ? _wantToVisit.isEmpty
                      ? const Center(
                          child: Text(
                            'Нет запланированных мест',
                            style: AppTextStyles.description14,
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _wantToVisit.length,
                          itemBuilder: (context, index) {
                            final place = _wantToVisit[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: FavoriteCard(
                                imageUrl: place['imageUrl'],
                                title: place['title'],
                                plannedDate: place['plannedDate'],
                                status: place['status'],
                                onDelete: () => _deleteFromWantToVisit(index),
                              ),
                            );
                          },
                        )
                  : _visited.isEmpty
                      ? const Center(
                          child: Text(
                            'Нет посещённых мест',
                            style: AppTextStyles.description14,
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _visited.length,
                          itemBuilder: (context, index) {
                            final place = _visited[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: FavoriteCard(
                                imageUrl: place['imageUrl'],
                                title: place['title'],
                                plannedDate: place['plannedDate'],
                                status: place['status'],
                                onDelete: () => _deleteFromVisited(index),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}