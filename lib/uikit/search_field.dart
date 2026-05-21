import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onFilterTap;
  final ValueChanged<String> onChanged;

  const SearchField({
    required this.controller,
    required this.onFilterTap,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8E9ED),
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
            // без colorFilter
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: const InputDecoration(
                hintText: 'Найти место',
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: AppColors.inactiveBlack,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF1A1A1A),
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