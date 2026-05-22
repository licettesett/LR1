import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';

class FilterScreen extends StatefulWidget {
  final List<Map<String, dynamic>> allPlaces;
  final Set<String> selectedCategories;
  final RangeValues? selectedDistance;
  
  const FilterScreen({
    required this.allPlaces,
    this.selectedCategories = const {},
    this.selectedDistance,
    super.key,
  });

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  // Выбранные категории
  late Set<String> _selectedCategories;
  late RangeValues _distanceRange;
  
  // Список категорий
  final List<Category> _categories = [
    Category(id: 'hotel', name: 'Отель', iconPath: 'assets/icons/categories/hotel.svg'),
    Category(id: 'restaurant', name: 'Ресторан', iconPath: 'assets/icons/categories/restaurant.svg'),
    Category(id: 'special', name: 'Особое место', iconPath: 'assets/icons/categories/star.svg'),
    Category(id: 'park', name: 'Парк', iconPath: 'assets/icons/categories/park.svg'),
    Category(id: 'museum', name: 'Музей', iconPath: 'assets/icons/categories/museum.svg'),
    Category(id: 'cafe', name: 'Кафе', iconPath: 'assets/icons/categories/cafe.svg'),
  ];

  void _toggleCategory(String id) {
    setState(() {
      if (_selectedCategories.contains(id)) {
        _selectedCategories.remove(id);
      } else {
        _selectedCategories.add(id);
      }
    });
  }

  void _clearAll() {
    setState(() {
      _selectedCategories.clear();
      _distanceRange = const RangeValues(10, 30);
    });
  }

  void _showResults() {
    // Возвращаем результат на предыдущий экран
    Navigator.pop(context, {
      'categories': _selectedCategories.toList(),
      'distance': _distanceRange,
    });
  }

  // Подсчет кол-ва мест по фильтрам
  int _getFilteredPlacesCount() {
    return widget.allPlaces.where((place) {
      if (_selectedCategories.isEmpty) return true;
      return _selectedCategories.contains(place['categoryId']);
    }).length;
  }

  @override
  void initState() {
    super.initState();
    _selectedCategories = Set<String>.from(widget.selectedCategories);
    _distanceRange = widget.selectedDistance ?? const RangeValues(10, 30);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text('Фильтры', style: AppTextStyles.title24),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: _clearAll,
            child: const Text(
              'Очистить',  // не капсом
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.03,
                color: AppColors.green,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Заголовок "КАТЕГОРИИ"
                  const Text(
                    'КАТЕГОРИИ',
                    style: AppTextStyles.caption12,
                  ),
                  const SizedBox(height: 16),
                  // Сетка категорий
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.9,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final isSelected = _selectedCategories.contains(category.id);
                      return GestureDetector(
                        onTap: () => _toggleCategory(category.id),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: const BoxDecoration(
                                    color: AppColors.lightGreen,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      category.iconPath,
                                      width: 32,
                                      height: 32,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.green,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Positioned(
                                    right: -2,
                                    bottom: -2,
                                    child: SvgPicture.asset(
                                      'assets/icons/categories/tick_choice.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              category.name,
                              style: AppTextStyles.caption12.copyWith(
                                color: isSelected ? AppColors.green : AppColors.secondary2,
                              ),
                            ),
                            const SizedBox(height: 20), // резервируем место
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  // Расстояние
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Расстояние',
                        style: AppTextStyles.distanceTitle16,
                      ),
                      Text(
                        'от ${_distanceRange.start.toInt()} до ${_distanceRange.end.toInt()} км',
                        style: AppTextStyles.description14,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Слайдер с белыми кружочками
                  SliderTheme(
                    data: SliderThemeData(
                      trackHeight: 2,
                      activeTrackColor: AppColors.green,
                      inactiveTrackColor: AppColors.secondary2.withValues(alpha: 0.3),
                      thumbColor: AppColors.white,  // белые кружочки
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
                      rangeThumbShape: const RoundRangeSliderThumbShape(),
                      rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
                    ),
                    child: RangeSlider(
                      values: _distanceRange,
                      min: 0,
                      max: 50,
                      divisions: 50,
                      activeColor: AppColors.green,
                      inactiveColor: AppColors.secondary2.withValues(alpha: 0.3),
                      labels: RangeLabels(
                        '${_distanceRange.start.toInt()} км',
                        '${_distanceRange.end.toInt()} км',
                      ),
                      onChanged: (RangeValues values) {
                        setState(() {
                          _distanceRange = values;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Кнопка "Показать (n)"
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _showResults,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Показать (${_getFilteredPlacesCount()})',
                  style: AppTextStyles.button14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Category {
  final String id;
  final String name;
  final String iconPath;

  Category({
    required this.id,
    required this.name,
    required this.iconPath,
  });
}