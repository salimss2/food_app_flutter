import 'package:flutter/foundation.dart';

class Offer {
  final String id;
  final String description;
  final double? discountPrice;

  Offer({required this.id, required this.description, this.discountPrice});

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      discountPrice: double.tryParse(json['discount_price']?.toString() ?? ''),
    );
  }
}

class MealOption {
  final int id;
  final int mealId;
  final String name;
  final double price;

  MealOption({
    required this.id,
    required this.mealId,
    required this.name,
    required this.price,
  });

  factory MealOption.fromJson(Map<String, dynamic> json) {
    return MealOption(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      mealId: int.tryParse(json['meal_id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
    );
  }
}

class Meal {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? imageUrl;
  final bool available;
  final List<Offer> offers;
  final String? discountType;
  final double? discountValue;
  final DateTime? discountStart;
  final DateTime? discountEnd;
  final double? priceAfterDiscount;
  final List<MealOption>? options;

  Meal({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    this.available = true,
    this.offers = const [],
    this.discountType,
    this.discountValue,
    this.discountStart,
    this.discountEnd,
    this.priceAfterDiscount,
    this.options,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    debugPrint('🍔 DEBUG PARSING MEAL: ${json['name']} | Variants Key: ${json['variants']} | Options Key: ${json['options']}');
    var offersList = json['offers'] as List?;
    
    final rawOptions = json['options'];
    List<MealOption>? parsedOptions;
    if (rawOptions != null && rawOptions is List) {
      parsedOptions = rawOptions.map((e) => MealOption.fromJson(e as Map<String, dynamic>)).toList();
    }

    
    DateTime? parseDateTime(dynamic value) {
      if (value == null) return null;
      try {
        return DateTime.parse(value.toString());
      } catch (_) {
        return null;
      }
    }

    return Meal(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      imageUrl: json['image_url']?.toString() ?? json['image']?.toString() ?? json['photo']?.toString(),
      available: _parseAvailable(json['available']),
      offers: offersList != null
          ? offersList
                .map((e) => Offer.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
      discountType: json['discount_type']?.toString(),
      discountValue: double.tryParse(json['discount_value']?.toString() ?? ''),
      discountStart: parseDateTime(json['discount_start']),
      discountEnd: parseDateTime(json['discount_end']),
      priceAfterDiscount: double.tryParse(json['price_after_discount']?.toString() ?? ''),
      options: parsedOptions,
    );
  }

  static bool _parseAvailable(dynamic value) {
    if (value == null) return true; // Default to true if not provided
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) {
      return value == '1' || value.toLowerCase() == 'true';
    }
    return true;
  }
}

class Menu {
  final String id;
  final String name;
  final List<Meal> meals;

  Menu({required this.id, required this.name, this.meals = const []});

  factory Menu.fromJson(Map<String, dynamic> json) {
    var mealsList = json['meals'] as List?;
    return Menu(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      meals: mealsList != null
          ? mealsList
                .map((e) => Meal.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
    );
  }
}

class Restaurant {
  final String id;
  final String name;
  final String address;
  final String distance;
  final double rating;
  final int ratingCount;
  final bool isOpen;
  final String? imageUrl;
  final List<String> tags;
  final List<Menu> menus;
  final List<Meal> meals;
  final List<Offer> offers;
  // Category & type fields
  final String? categoryId;
  final List<String> categoryIds;
  final String? categoryName;
  final String? categorySlug;
  final String? type;
  final bool isHomeBusiness;

  Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.distance,
    required this.rating,
    this.ratingCount = 0,
    required this.isOpen,
    this.imageUrl,
    this.tags = const [],
    this.menus = const [],
    this.meals = const [],
    this.offers = const [],
    this.categoryId,
    this.categoryIds = const [],
    this.categoryName,
    this.categorySlug,
    this.type,
    this.isHomeBusiness = false,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    final List<String> parsedTags = [];
    final List<String> parsedCategoryIds = [];
    String? resolvedCategoryId = json['category_id']?.toString();
    String? resolvedCategoryName = json['category_name']?.toString();
    String? resolvedCategorySlug = json['category_slug']?.toString();
    String? resolvedType = json['type']?.toString() ?? json['restaurant_type']?.toString();

    // 1. Parse raw tags
    var rawTags = json['tags'];
    if (rawTags is List) {
      for (var t in rawTags) {
        if (t != null) parsedTags.add(t.toString().trim());
      }
    } else if (rawTags is String && rawTags.isNotEmpty) {
      parsedTags.addAll(rawTags.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty));
    }

    // 2. Parse category field (object, string, or id)
    var rawCategory = json['category'];
    if (rawCategory is Map<String, dynamic>) {
      if (rawCategory['id'] != null) {
        resolvedCategoryId ??= rawCategory['id'].toString();
        parsedCategoryIds.add(rawCategory['id'].toString());
      }
      if (rawCategory['name'] != null) {
        resolvedCategoryName ??= rawCategory['name'].toString();
        parsedTags.add(rawCategory['name'].toString());
      }
      if (rawCategory['slug'] != null) {
        resolvedCategorySlug ??= rawCategory['slug'].toString();
        parsedTags.add(rawCategory['slug'].toString());
      }
    } else if (rawCategory is String && rawCategory.isNotEmpty) {
      resolvedCategoryName ??= rawCategory;
      parsedTags.add(rawCategory);
    }

    // 3. Parse categories array
    var rawCategories = json['categories'];
    if (rawCategories is List) {
      for (var cat in rawCategories) {
        if (cat is Map<String, dynamic>) {
          if (cat['id'] != null) parsedCategoryIds.add(cat['id'].toString());
          if (cat['name'] != null) parsedTags.add(cat['name'].toString());
          if (cat['slug'] != null) parsedTags.add(cat['slug'].toString());
        } else if (cat != null) {
          parsedTags.add(cat.toString());
          parsedCategoryIds.add(cat.toString());
        }
      }
    }

    if (resolvedCategoryId != null && resolvedCategoryId.isNotEmpty) {
      parsedCategoryIds.add(resolvedCategoryId);
    }
    if (resolvedType != null && resolvedType.isNotEmpty) {
      parsedTags.add(resolvedType);
    }
    if (json['cuisine'] != null) parsedTags.add(json['cuisine'].toString());
    if (json['cuisine_type'] != null) parsedTags.add(json['cuisine_type'].toString());

    bool isHomeBiz = (json['is_home_business'] == true) ||
        (json['is_home_business'] == 1) ||
        (json['is_home_business'] == '1') ||
        (resolvedType?.toLowerCase() == 'home_business') ||
        (resolvedCategorySlug?.toLowerCase() == 'home_business') ||
        (resolvedCategoryName?.toLowerCase() == 'home_business') ||
        (resolvedCategoryName == 'متاجر منزلية') ||
        (resolvedCategoryName == 'مشاريع منزلية') ||
        parsedTags.any((t) => t.toLowerCase() == 'home_business' || t == 'متاجر منزلية' || t == 'مشاريع منزلية');

    if (isHomeBiz) {
      parsedTags.add('home_business');
      parsedTags.add('متاجر منزلية');
    }

    var menusList = json['menus'] as List?;
    var mealsList = json['meals'] as List?;
    var offersList = json['offers'] as List?;

    bool isOpen = (json['is_open'] == true) || 
                  (json['is_open'] == 1) || 
                  (json['is_open'] == '1') || 
                  (json['status']?.toString().toLowerCase() == 'open');

    final double parsedRating = double.tryParse(
      (json['rating'] ??
       json['average_rating'] ??
       json['rate'] ??
       json['rating_score'] ??
       '0.0').toString(),
    ) ?? 0.0;

    final int parsedRatingCount = int.tryParse(
      (json['rating_count'] ??
       json['ratings_count'] ??
       json['reviews_count'] ??
       json['review_count'] ??
       json['ratingCount'] ??
       '0').toString(),
    ) ?? 0;

    return Restaurant(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      distance: json['distance']?.toString() ?? '0.0',
      rating: parsedRating,
      ratingCount: parsedRatingCount,
      isOpen: isOpen,
      imageUrl: json['logo']?.toString() ?? json['image_url']?.toString() ?? json['cover_image']?.toString(),
      tags: parsedTags.toSet().toList(),
      menus: menusList != null
          ? menusList
                .map((e) => Menu.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
      meals: mealsList != null
          ? mealsList
                .map((e) => Meal.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
      offers: offersList != null
          ? offersList
                .map((e) => Offer.fromJson(e as Map<String, dynamic>))
                .toList()
          : [],
      categoryId: resolvedCategoryId,
      categoryIds: parsedCategoryIds.toSet().toList(),
      categoryName: resolvedCategoryName,
      categorySlug: resolvedCategorySlug,
      type: resolvedType,
      isHomeBusiness: isHomeBiz,
    );
  }

  /// Evaluates whether this restaurant matches the given selected category.
  bool matchesCategory(dynamic selectedCategory) {
    if (selectedCategory == null) return true;

    String targetId = '';
    String targetSlug = '';
    String targetName = '';
    String targetNameAr = '';
    String targetNameEn = '';

    if (selectedCategory is Map) {
      targetId = selectedCategory['id']?.toString().trim().toLowerCase() ?? '';
      targetSlug = (selectedCategory['slug'] ?? selectedCategory['name'] ?? '')
          .toString()
          .trim()
          .toLowerCase();
      targetName = selectedCategory['name']?.toString().trim().toLowerCase() ?? '';
      targetNameAr = selectedCategory['name_ar']?.toString().trim().toLowerCase() ?? '';
      targetNameEn = selectedCategory['name_en']?.toString().trim().toLowerCase() ?? '';
    } else if (selectedCategory is String) {
      final clean = selectedCategory.trim().toLowerCase();
      if (clean.isEmpty || clean == 'all' || clean == 'الكل' || clean == 'all_categories') {
        return true;
      }
      targetSlug = clean;
      targetName = clean;
      targetId = clean;
    } else {
      targetId = selectedCategory.toString().trim().toLowerCase();
      targetSlug = targetId;
      targetName = targetId;
    }

    if (targetSlug == 'all' || targetSlug == 'الكل' || targetSlug == 'all_categories' ||
        targetName == 'all' || targetName == 'الكل' || targetName == 'all_categories' ||
        (targetId.isEmpty && targetSlug.isEmpty && targetName.isEmpty)) {
      return true;
    }

    // 1. Direct ID match
    if (targetId.isNotEmpty) {
      if (categoryId != null && categoryId!.trim().toLowerCase() == targetId) return true;
      if (categoryIds.any((id) => id.trim().toLowerCase() == targetId)) return true;
    }

    // 2. Direct Slug / Type / Name equality
    if (targetSlug.isNotEmpty) {
      if (categorySlug != null && categorySlug!.trim().toLowerCase() == targetSlug) return true;
      if (type != null && type!.trim().toLowerCase() == targetSlug) return true;
      if (categoryName != null && categoryName!.trim().toLowerCase() == targetSlug) return true;
    }

    // 3. Build synonym keyword set for the selected category
    final Set<String> queryKeywords = {};
    for (var s in [targetSlug, targetName, targetNameAr, targetNameEn]) {
      if (s.isNotEmpty) {
        queryKeywords.add(s);
        // Also split words
        queryKeywords.addAll(s.split(RegExp(r'[\s_\-]+')).where((e) => e.length > 1));
      }
    }

    // Map common domain synonyms
    final String combinedTarget = '$targetSlug $targetName $targetNameAr $targetNameEn'.toLowerCase();

    if (combinedTarget.contains('home_business') ||
        combinedTarget.contains('home-business') ||
        combinedTarget.contains('home_projects') ||
        combinedTarget.contains('منزلية') ||
        combinedTarget.contains('متاجر منزلية') ||
        combinedTarget.contains('مشاريع منزلية') ||
        combinedTarget.contains('أسر منتجة')) {
      if (isHomeBusiness) return true;
      queryKeywords.addAll([
        'home_business', 'home-business', 'homebusiness', 'home_projects',
        'متاجر منزلية', 'مشاريع منزلية', 'منزلي', 'منزلية', 'طبخ منزلي', 'أسر منتجة'
      ]);
    }

    if (combinedTarget.contains('dessert') ||
        combinedTarget.contains('sweet') ||
        combinedTarget.contains('حلويات') ||
        combinedTarget.contains('حلى') ||
        combinedTarget.contains('حلا') ||
        combinedTarget.contains('كيك') ||
        combinedTarget.contains('cake') ||
        combinedTarget.contains('bakery')) {
      queryKeywords.addAll([
        'desserts', 'dessert', 'sweets', 'sweet', 'حلويات', 'حلى', 'حلا',
        'كيك', 'cake', 'pastry', 'bakery', 'مخبوزات', 'ايس كريم', 'ice cream', 'معصوب', 'كنافة'
      ]);
    }

    if (combinedTarget.contains('fast_food') ||
        combinedTarget.contains('fast-food') ||
        combinedTarget.contains('fastfood') ||
        combinedTarget.contains('وجبات سريعة') ||
        combinedTarget.contains('سريعة') ||
        combinedTarget.contains('burger') ||
        combinedTarget.contains('برجر') ||
        combinedTarget.contains('shawarma') ||
        combinedTarget.contains('شاورما') ||
        combinedTarget.contains('broast') ||
        combinedTarget.contains('بروست')) {
      queryKeywords.addAll([
        'fast_food', 'fast-food', 'fastfood', 'وجبات سريعة', 'سريعة', 'برجر',
        'burger', 'pizza', 'بيتزا', 'شاورما', 'shawarma', 'بروست', 'بروستد', 'broast', 'sandwich'
      ]);
    }

    if (combinedTarget.contains('cafe') ||
        combinedTarget.contains('coffee') ||
        combinedTarget.contains('كافيه') ||
        combinedTarget.contains('مقهى') ||
        combinedTarget.contains('كوفي') ||
        combinedTarget.contains('قهوة') ||
        combinedTarget.contains('drink') ||
        combinedTarget.contains('مشروبات')) {
      queryKeywords.addAll([
        'cafe', 'coffee', 'كافيه', 'مقهى', 'كوفي', 'قهوة', 'مشروبات',
        'drinks', 'beverages', 'tea', 'شاي', 'juice', 'عصير', 'عصائر', 'موهيتو'
      ]);
    }

    if (combinedTarget.contains('popular') ||
        combinedTarget.contains('traditional') ||
        combinedTarget.contains('شعبي') ||
        combinedTarget.contains('مندي') ||
        combinedTarget.contains('مضغوط')) {
      queryKeywords.addAll([
        'popular', 'traditional', 'شعبي', 'مأكولات شعبية', 'مندي', 'مضغوط', 'مظبي', 'عقدة', 'بلدي', 'yemeni'
      ]);
    }

    if (combinedTarget.contains('grill') ||
        combinedTarget.contains('bbq') ||
        combinedTarget.contains('مشويات') ||
        combinedTarget.contains('مشاوي')) {
      queryKeywords.addAll([
        'grill', 'grills', 'bbq', 'مشويات', 'مشاوي', 'مشوي', 'كباب', 'شواء'
      ]);
    }

    if (combinedTarget.contains('pizza') || combinedTarget.contains('بيتزا')) {
      queryKeywords.addAll(['pizza', 'بيتزا', 'بيبروني', 'مارغريتا']);
    }

    if (combinedTarget.contains('seafood') ||
        combinedTarget.contains('fish') ||
        combinedTarget.contains('بحري') ||
        combinedTarget.contains('سمك') ||
        combinedTarget.contains('أسماك')) {
      queryKeywords.addAll(['seafood', 'fish', 'مأكولات بحرية', 'أسماك', 'سمك', 'بحري']);
    }

    if (combinedTarget.contains('healthy') ||
        combinedTarget.contains('صحي') ||
        combinedTarget.contains('دايت') ||
        combinedTarget.contains('salad') ||
        combinedTarget.contains('سلطة')) {
      queryKeywords.addAll(['healthy', 'صحي', 'دايت', 'diet', 'سلطات', 'salad', 'fit']);
    }

    // 4. Match against normalized tokens
    final List<String> restaurantTokens = [
      ...tags.map((t) => t.trim().toLowerCase()).where((t) => t.isNotEmpty),
      if (categoryName != null && categoryName!.trim().isNotEmpty) categoryName!.trim().toLowerCase(),
      if (categorySlug != null && categorySlug!.trim().isNotEmpty) categorySlug!.trim().toLowerCase(),
      if (type != null && type!.trim().isNotEmpty) type!.trim().toLowerCase(),
      if (name.trim().isNotEmpty) name.trim().toLowerCase(),
    ];

    for (var keyword in queryKeywords) {
      final cleanKeyword = keyword.trim().toLowerCase();
      if (cleanKeyword.isEmpty) continue;

      for (var token in restaurantTokens) {
        if (token == cleanKeyword ||
            token.contains(cleanKeyword) ||
            (token.length >= 3 && cleanKeyword.contains(token))) {
          return true;
        }
      }

      // Check inner menus & meals
      for (var menu in menus) {
        final mName = menu.name.trim().toLowerCase();
        if (mName == cleanKeyword || mName.contains(cleanKeyword)) return true;
        for (var meal in menu.meals) {
          final mealName = meal.name.trim().toLowerCase();
          final mealDesc = meal.description.trim().toLowerCase();
          if (mealName.contains(cleanKeyword) || mealDesc.contains(cleanKeyword)) {
            return true;
          }
        }
      }

      for (var meal in meals) {
        final mealName = meal.name.trim().toLowerCase();
        final mealDesc = meal.description.trim().toLowerCase();
        if (mealName.contains(cleanKeyword) || mealDesc.contains(cleanKeyword)) {
          return true;
        }
      }
    }

    return false;
  }
}
