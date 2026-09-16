import 'package:flutter_test/flutter_test.dart';
import 'package:customer_app/models/restaurant_model.dart';

void main() {
  group('Category Filtering & Matching Tests', () {
    final homeBusinessRest = Restaurant.fromJson({
      'id': '1',
      'name': 'متجر أطايب للحلويات المنزلية',
      'type': 'home_business',
      'is_home_business': 1,
      'tags': ['home_business', 'متاجر منزلية', 'حلويات منزلية'],
    });

    final fastFoodRest = Restaurant.fromJson({
      'id': '2',
      'name': 'برجر كينج المكلا',
      'category_id': '2',
      'category_name': 'Fast Food',
      'category_slug': 'fast_food',
      'tags': ['burger', 'وجبات سريعة', 'برجر'],
    });

    final dessertRest = Restaurant.fromJson({
      'id': '3',
      'name': 'حلويات الشاطئ',
      'category': {'id': 3, 'name': 'حلويات', 'slug': 'desserts'},
      'tags': ['sweets', 'كيك', 'حلى'],
    });

    final cafeRest = Restaurant.fromJson({
      'id': '4',
      'name': 'كافيه الخور',
      'type': 'cafe',
      'tags': ['coffee', 'كافيه', 'مشروبات'],
    });

    test('All / null / empty resets filter and matches all restaurants', () {
      expect(homeBusinessRest.matchesCategory(null), isTrue);
      expect(homeBusinessRest.matchesCategory(''), isTrue);
      expect(homeBusinessRest.matchesCategory('all'), isTrue);
      expect(homeBusinessRest.matchesCategory('الكل'), isTrue);
      expect(homeBusinessRest.matchesCategory({'slug': 'all'}), isTrue);

      expect(fastFoodRest.matchesCategory(null), isTrue);
      expect(dessertRest.matchesCategory(null), isTrue);
      expect(cafeRest.matchesCategory(null), isTrue);
    });

    test('Home business matches by slug, Arabic name, type, and map', () {
      expect(homeBusinessRest.matchesCategory('home_business'), isTrue);
      expect(homeBusinessRest.matchesCategory('متاجر منزلية'), isTrue);
      expect(
        homeBusinessRest.matchesCategory({
          'id': 'home_business',
          'slug': 'home_business',
          'name': 'home_business',
          'name_ar': 'متاجر منزلية',
        }),
        isTrue,
      );

      // Other restaurants should not match home_business
      expect(fastFoodRest.matchesCategory('home_business'), isFalse);
      expect(cafeRest.matchesCategory('home_business'), isFalse);
    });

    test('Fast food matches by English slug, Arabic name, category ID, and tag keywords', () {
      expect(fastFoodRest.matchesCategory('fast_food'), isTrue);
      expect(fastFoodRest.matchesCategory('وجبات سريعة'), isTrue);
      expect(fastFoodRest.matchesCategory('2'), isTrue);
      expect(fastFoodRest.matchesCategory({'id': '2', 'slug': 'fast_food'}), isTrue);

      expect(dessertRest.matchesCategory('fast_food'), isFalse);
    });

    test('Desserts matches by slug, name, nested category map, and Arabic synonyms', () {
      expect(dessertRest.matchesCategory('desserts'), isTrue);
      expect(dessertRest.matchesCategory('حلويات'), isTrue);
      expect(dessertRest.matchesCategory({'id': 3, 'slug': 'desserts', 'name_ar': 'حلويات'}), isTrue);

      expect(cafeRest.matchesCategory('desserts'), isFalse);
    });

    test('Cafe matches by type and keyword', () {
      expect(cafeRest.matchesCategory('cafe'), isTrue);
      expect(cafeRest.matchesCategory('كافيه'), isTrue);
      expect(cafeRest.matchesCategory('coffee'), isTrue);

      expect(fastFoodRest.matchesCategory('cafe'), isFalse);
    });
  });
}
