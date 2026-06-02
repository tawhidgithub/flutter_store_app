import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../component/product_card.dart';
import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store'),
        centerTitle: true,
        actions: [
          Obx(() => IconButton(
            onPressed: () => controller.toggleTheme(),
            icon: Icon(
              !controller.isDark.value ? Icons.light_mode : Icons.dark_mode,
            ),
          )),
        ],
      ),
      body: Column(
        children: [
          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => controller.searchProduct(value),
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),

          Expanded(
            child: Obx(() {
              /// 🔄 LOADING STATE
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              /// ❌ ERROR STATE
              if (controller.error.isNotEmpty) {
                return Center(
                  child: Text(
                    controller.error.value,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }

              /// 📭 EMPTY SEARCH RESULT
              if (controller.filteredProducts.isEmpty) {
                return const Center(
                  child: Text('No products found'),
                );
              }

              /// ✅ SUCCESS STATE
              return RefreshIndicator(
                onRefresh:
                controller.fetchProducts,
                child: ListView.builder(
                  itemCount: controller.filteredProducts.length,
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    final item = controller.filteredProducts[index];
                
                    return GestureDetector(
                      onTap: () => Get.toNamed(Routes.DETAILS, arguments: item),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: ProductCard(
                          image: item.image,
                          title: item.title,
                          price: item.price,
                          rating: item.rating,
                          isFavorite: controller.favorites.contains(item.id),
                          onFavoriteToggle: () => controller.toggleFavorite(item.id),
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}