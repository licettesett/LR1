import 'package:shared_preferences/shared_preferences.dart';

class HistoryStorage {
  static const String _historyKey = 'search_history';
  static const int _maxHistorySize = 10;

  Future<void> addSearchQuery(String query) async {
    if (query.trim().isEmpty) return;
    
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_historyKey) ?? [];
    
    history.remove(query);
    history.insert(0, query);
    
    if (history.length > _maxHistorySize) {
      history = history.sublist(0, _maxHistorySize);
    }
    
    await prefs.setStringList(_historyKey, history);
  }

  Future<List<String>> getSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_historyKey) ?? [];
  }

  // Удаление одного запроса
  Future<void> removeSearchQuery(String query) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_historyKey) ?? [];
    history.remove(query);
    await prefs.setStringList(_historyKey, history);
  }

  // Полная очистка истории
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}