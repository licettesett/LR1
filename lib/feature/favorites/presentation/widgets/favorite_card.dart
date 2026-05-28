import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';

class FavoriteCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String plannedDate;
  final String status;
  final VoidCallback onDelete;

  const FavoriteCard({
    required this.imageUrl,
    required this.title,
    required this.plannedDate,
    required this.status,
    required this.onDelete,
    super.key,
  });

void _confirmDelete(BuildContext context) async {
  final shouldDelete = await showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Удалить из избранного?'),
      content: Text('Вы уверены, что хотите удалить "$title" из избранного?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Отмена'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          style: TextButton.styleFrom(foregroundColor: AppColors.error),
          child: const Text('Удалить'),
        ),
      ],
    ),
  );
  
  if (shouldDelete == true) {
    onDelete();
  }
}

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(title),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/bucket.svg',
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
            ),
            const SizedBox(height: 4),
            const Text(
              'Удалить',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 16 / 12,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
      confirmDismiss: (direction) async {
        return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Удалить из избранного?'),
            content: Text('Вы уверены, что хотите удалить "$title" из избранного?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Отмена'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(foregroundColor: AppColors.error),
                child: const Text('Удалить'),
              ),
            ],
          ),
        );
      },
      onDismissed: (direction) {
        onDelete();
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхняя часть с картинкой
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 160,
                        color: AppColors.secondary2,
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                  // Крестик удаления и календарик справа сверху
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/calendar.svg',
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => _confirmDelete(context),
                          child: SvgPicture.asset(
                            'assets/icons/delete.svg',
                            width: 24,
                            height: 24,
                            colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Нижняя часть
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.title16,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    plannedDate,
                    style: const TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 18 / 14,
                      color: AppColors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    status,
                    style: AppTextStyles.description14,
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