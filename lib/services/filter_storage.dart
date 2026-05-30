import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class FilterStorage {
  static const String _filterKey = 'saved_filter';

  Future<void> saveFilter(Set<String> categories, RangeValues? distance) async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'categories': categories.toList(),
      'distanceStart': distance?.start ?? 10,
      'distanceEnd': distance?.end ?? 30,
    };
    await prefs.setString(_filterKey, jsonEncode(data));
  }

  Future<Map<String, dynamic>> loadFilter() async {
    final prefs = await SharedPreferences.getInstance();
    final filterStr = prefs.getString(_filterKey);
    if (filterStr == null) {
      return {
        'categories': <String>{},
        'distance': const RangeValues(10, 30),
      };
    }
    final data = jsonDecode(filterStr) as Map<String, dynamic>;
    return {
      'categories': Set<String>.from(data['categories'] as List),
      'distance': RangeValues(
        (data['distanceStart'] as num).toDouble(),
        (data['distanceEnd'] as num).toDouble(),
      ),
    };
  }
}