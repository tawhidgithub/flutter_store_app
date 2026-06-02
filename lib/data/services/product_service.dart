import 'package:dio/dio.dart';

class ProductService {
  final Dio dio = Dio();

  Future<List<dynamic>> getProducts() async {
    final response = await dio.get(
      'https://fakestoreapi.com/products',
    );

    return response.data;
  }
}