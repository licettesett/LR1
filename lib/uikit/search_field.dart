import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final VoidCallback onFilterTap;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback? onTap;

  const SearchField({
    required this.controller,
    this.focusNode,
    required this.onFilterTap,
    required this.onChanged,
    required this.onSubmitted,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isDark ? AppColors.main : AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.secondary : const Color(0xFFE8E9ED),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          SvgPicture.asset(
            'assets/icons/search/search.svg',
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(
              isDark ? AppColors.white : AppColors.inactiveBlack,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              onTap: onTap, // Добавляем onTap прямо в TextField
              decoration: InputDecoration(
                hintText: 'Найти место',
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: isDark ? AppColors.secondary2 : AppColors.inactiveBlack,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
              style: TextStyle(
                fontSize: 16,
                color: isDark ? AppColors.white : const Color(0xFF1A1A1A),
                fontWeight: FontWeight.w400,
              ),
              cursorColor: AppColors.green,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: onFilterTap,
              child: SvgPicture.asset(
                'assets/icons/search/filter.svg',
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(AppColors.green, BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
    );
  }
}