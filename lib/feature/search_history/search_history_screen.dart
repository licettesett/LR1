import 'package:flutter/material.dart';
import 'package:pw1/services/history_storage.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';

class SearchHistoryScreen extends StatefulWidget {
  final Function(String) onQuerySelected;
  final VoidCallback onClose;

  const SearchHistoryScreen({
    required this.onQuerySelected,
    required this.onClose,
    super.key,
  });

  @override
  State<SearchHistoryScreen> createState() => _SearchHistoryScreenState();
}

class _SearchHistoryScreenState extends State<SearchHistoryScreen> {
  final HistoryStorage _historyStorage = HistoryStorage();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  List<String> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
    // Автоматически показываем клавиатуру при открытии
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final history = await _historyStorage.getSearchHistory();
    setState(() {
      _history = history;
      _isLoading = false;
    });
  }

  Future<void> _removeItem(String query) async {
    await _historyStorage.removeSearchQuery(query);
    await _loadHistory();
  }

  Future<void> _clearAllHistory() async {
    await _historyStorage.clearHistory();
    await _loadHistory();
  }

  void _performSearch(String query) {
    if (query.trim().isNotEmpty) {
      widget.onQuerySelected(query);
      Navigator.of(context).pop(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.main : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Верхняя панель с полем поиска и кнопкой закрытия
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Кнопка "Назад" (стрелка)
                  GestureDetector(
                    onTap: widget.onClose,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Поле поиска
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.secondary : const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? AppColors.secondary2 : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          Icon(
                            Icons.search,
                            size: 20,
                            color: AppColors.secondary2,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              focusNode: _searchFocusNode,
                              onSubmitted: _performSearch,
                              style: AppTextStyles.description14.copyWith(
                                color: isDark ? AppColors.white : AppColors.secondary2,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Найти место',
                                hintStyle: AppTextStyles.caption12.copyWith(
                                  color: AppColors.secondary2.withValues(alpha: 0.7),
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          if (_searchController.text.isNotEmpty)
                            IconButton(
                              icon: Icon(
                                Icons.clear,
                                size: 18,
                                color: AppColors.secondary2,
                              ),
                              onPressed: () {
                                _searchController.clear();
                              },
                            ),
                          const SizedBox(width: 8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Контент: история поиска
            if (_isLoading)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_history.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.history,
                        size: 64,
                        color: AppColors.secondary2.withValues(alpha: 0.5),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'История поиска пуста',
                        style: AppTextStyles.description14.copyWith(
                          color: AppColors.secondary2,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Заголовок "ВЫ ИСКАЛИ"
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Text(
                        'Вы искали',
                        style: AppTextStyles.caption12,
                      ),
                    ),
                    // Список истории
                    Expanded(
                      child: ListView.builder(
                        itemCount: _history.length,
                        itemBuilder: (context, index) {
                          final query = _history[index];
                          return Column(
                            children: [
                              Container(
                                height: 48,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          _searchController.text = query;
                                          _performSearch(query);
                                        },
                                        child: Text(
                                          query,
                                          style: AppTextStyles.description14.copyWith(
                                            color: isDark ? AppColors.white : AppColors.secondary2,
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.close,
                                        size: 18,
                                        color: AppColors.secondary2,
                                      ),
                                      onPressed: () => _removeItem(query),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(
                                height: 1,
                                thickness: 0.5,
                                color: isDark 
                                    ? AppColors.secondary2.withValues(alpha: 0.3) 
                                    : Colors.grey.shade200,
                                indent: 16,
                                endIndent: 16,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    // Кнопка "ОЧИСТИТЬ ИСТОРИЮ"
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: TextButton(
                          onPressed: _clearAllHistory,
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.transparent,
                          ),
                          child: const Text(
                            'Очистить историю',
                            style: AppTextStyles.skip16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}