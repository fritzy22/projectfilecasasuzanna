import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/styles.dart';

void main() {
  group('AppColors', () {
    test('black is correct hex value', () {
      expect(AppColors.black, const Color(0xFF000000));
    });

    test('white is correct hex value', () {
      expect(AppColors.white, const Color(0xFFFFFFFF));
    });

    test('blue is correct hex value', () {
      expect(AppColors.blue, const Color(0xFF2A6AE3));
    });

    test('gold is correct hex value', () {
      expect(AppColors.gold, const Color(0xFFB8A14C));
    });

    test('grayDark is correct hex value', () {
      expect(AppColors.grayDark, const Color(0xFF111111));
    });

    test('teal is correct hex value', () {
      expect(AppColors.teal, const Color(0xFF5FD3C5));
    });

    test('purple is correct hex value', () {
      expect(AppColors.purple, const Color(0xFF7A6CFF));
    });
  });

  group('AppText', () {
    test('logo style has correct properties', () {
      expect(AppText.logo.fontSize, 22);
      expect(AppText.logo.fontWeight, FontWeight.bold);
      expect(AppText.logo.letterSpacing, 2);
      expect(AppText.logo.color, AppColors.white);
    });

    test('sectionTitle style has correct properties', () {
      expect(AppText.sectionTitle.fontSize, 20);
      expect(AppText.sectionTitle.fontWeight, FontWeight.bold);
      expect(AppText.sectionTitle.color, AppColors.white);
    });

    test('price style has correct properties', () {
      expect(AppText.price.fontSize, 26);
      expect(AppText.price.fontWeight, FontWeight.bold);
      expect(AppText.price.color, AppColors.teal);
    });
  });

  group('AppDecorations', () {
    test('packageCard returns BoxDecoration with rounded corners', () {
      final decoration = AppDecorations.packageCard();
      expect(decoration.borderRadius, BorderRadius.circular(18));
    });

    test('packageCard non-featured uses grey gradient', () {
      final decoration = AppDecorations.packageCard();
      final gradient = decoration.gradient as LinearGradient;
      expect(gradient.begin, Alignment.topCenter);
      expect(gradient.end, Alignment.bottomCenter);
      expect(gradient.colors[1], AppColors.grayDark);
    });

    test('packageCard featured uses teal-purple gradient', () {
      final decoration = AppDecorations.packageCard(featured: true);
      final gradient = decoration.gradient as LinearGradient;
      expect(gradient.colors[0], AppColors.teal);
      expect(gradient.colors[1], AppColors.purple);
    });

    test('packageCard featured and non-featured have different gradients', () {
      final featured = AppDecorations.packageCard(featured: true);
      final nonFeatured = AppDecorations.packageCard(featured: false);
      final featuredGradient = featured.gradient as LinearGradient;
      final nonFeaturedGradient = nonFeatured.gradient as LinearGradient;
      expect(featuredGradient.colors, isNot(equals(nonFeaturedGradient.colors)));
    });
  });
}
