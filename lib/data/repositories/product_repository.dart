import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductRepository {
  final ProductService service = ProductService();

  Future<List<ProductModel>> fetchProducts() async {
    final data = await service.getProducts();

    return data
        .map<ProductModel>(
          (e) => ProductModel.fromJson(e),
    )
        .toList();
  }
}