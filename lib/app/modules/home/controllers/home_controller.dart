import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/models/product_model.dart';
import '../../../../data/repositories/product_repository.dart';
import '../../../../core/services/favorite_service.dart';

class HomeController extends GetxController {
  final ProductRepository repository = ProductRepository();
  final FavoriteService _favoriteService = FavoriteService();

  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final favorites = <int>{}.obs;

  final isLoading = false.obs;
  final error = ''.obs;
  final isDark = Get.isDarkMode.obs;

  @override
  void onInit() {
    fetchProducts();
    loadFavorites();
    super.onInit();
  }

  void loadFavorites() {
    favorites.assignAll(_favoriteService.getFavorites());
  }

  void toggleFavorite(int id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    _favoriteService.saveFavorites(favorites.toList());
  }

  void searchProduct(String query) {
    if (query.isEmpty) {
      filteredProducts.assignAll(products);
    } else {
      final result = products
          .where((product) =>
              product.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
      filteredProducts.assignAll(result);
    }
  }

  void toggleTheme() {
    Get.changeThemeMode(isDark.value ? ThemeMode.light : ThemeMode.dark);
    isDark.value = !isDark.value;
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final result = await repository.fetchProducts();
      products.assignAll(result);
      filteredProducts.assignAll(result);
      error.value = '';
    } catch (e) {
      error.value = 'Failed to load products';
    } finally {
      isLoading.value = false;
    }
  }
}
