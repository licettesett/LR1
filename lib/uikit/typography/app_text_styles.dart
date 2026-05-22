import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class AppTextStyles {
  // 32px, bold (цены, большие цифры)
  static const TextStyle price32 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 36 / 32,
    color: AppColors.main,
  );

  // 24px, bold (заголовки: Список интересных мест, название места на детальной)
  static const TextStyle title24 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.main,
  );

  // 18px, medium (подзаголовки категорий)
  static const TextStyle subtitle18 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 24 / 18,
    color: AppColors.main,
  );

  // 16px, medium (названия мест в карточке)
  static const TextStyle title16 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 20 / 16,
    color: AppColors.main,
  );

  // 14px, bold (выделенное описание, категория на детальной)
  static const TextStyle descriptionBold14 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 18 / 14,
    color: AppColors.main,
  );

  // 14px, regular (обычное описание)
  static const TextStyle description14 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 18 / 14,
    color: AppColors.secondary2,
  );

  // 14px, regular, черный (информация типа "закрыто")
  static const TextStyle info14 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 18 / 14,
    color: AppColors.main,
  );

  // 12px, regular (маленькие подписи)
  static const TextStyle caption12 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    color: AppColors.secondary2,
  );

  // Кнопка (14px, bold, uppercase, с интервалом 3%)
  static const TextStyle button14 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.03,
    color: AppColors.white,
  );

  // Кнопка "Пропустить" (16px, medium, зеленая)
  static const TextStyle skip16 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 20 / 16,
    color: AppColors.green,
  );

  // Категория на карточке (14px, bold, белая)
  static const TextStyle category14White = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 18 / 14,
    color: AppColors.white,
  );

  // Заголовок онбординга (24px, bold, центрированный)
  static const TextStyle onboardingTitle24 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.main,
  );

  // Описание онбординга (14px, regular, центрированный)
  static const TextStyle onboardingDescription14 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 18 / 14,
    color: AppColors.secondary2,
  );

  // 16px, regular (заголовок "Расстояние")
  static const TextStyle distanceTitle16 = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 20 / 16,
    color: AppColors.main,
  );
}