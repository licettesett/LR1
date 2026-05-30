import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';
import 'package:pw1/services/favorites_service.dart';

class PlaceDetailScreen extends StatefulWidget {
  final String title;
  final String category;
  final String status;
  final String description;
  final List<String> imageUrls;
  final int placeId;
  final bool isFavorite;

  const PlaceDetailScreen({
    required this.title,
    required this.category,
    required this.status,
    required this.description,
    required this.imageUrls,
    required this.placeId,
    required this.isFavorite,
    super.key,
  });

  @override
  State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> {
  late bool _isFavorite;
  final FavoritesService _favoritesService = FavoritesService();
  final PageController _pageController = PageController();
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  void _toggleFavorite() async {
    final newValue = !_isFavorite;
    setState(() {
      _isFavorite = newValue;
    });
    await _favoritesService.saveFavorite(widget.placeId, newValue);
  }

  void _buildRoute() {
    print('Построить маршрут');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Галерея изображений
          Stack(
            children: [
              SizedBox(
                height: 360,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (int index) {
                    setState(() {
                      _currentImageIndex = index;
                    });
                  },
                  itemCount: widget.imageUrls.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      widget.imageUrls[index],
                      width: double.infinity,
                      height: 360,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.secondary2.withValues(alpha: 0.2),
                          child: const Icon(Icons.image, size: 50, color: AppColors.secondary2),
                        );
                      },
                    );
                  },
                ),
              ),
              // Индикатор страниц
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(widget.imageUrls.length, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentImageIndex == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentImageIndex == index ? AppColors.green : AppColors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }),
                ),
              ),
              // Кнопка "Назад"
              Positioned(
                top: 16,
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back, color: AppColors.white),
                  ),
                ),
              ),
            ],
          ),
          // Детальная информация
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: AppTextStyles.title24,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        widget.category,
                        style: AppTextStyles.descriptionBold14,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.status,
                        style: AppTextStyles.description14,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.description,
                    style: AppTextStyles.description14,
                  ),
                  const SizedBox(height: 24),
                  // Кнопка "Построить маршрут"
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: _buildRoute,
                      icon: SvgPicture.asset(
                        'assets/icons/go.svg',
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                      ),
                      label: const Text(
                        'ПОСТРОИТЬ МАРШРУТ',
                        style: AppTextStyles.button14,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Кнопка "В избранное"
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _toggleFavorite,
                      icon: SvgPicture.asset(
                        _isFavorite
                            ? 'assets/icons/card_menu/heart_full.svg'
                            : 'assets/icons/card_menu/heart.svg',
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(AppColors.green, BlendMode.srcIn),
                      ),
                      label: Text(
                        'В ИЗБРАННОЕ',
                        style: AppTextStyles.button14.copyWith(color: AppColors.green),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.green, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}