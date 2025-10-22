import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class DummyService {
  static const String base = 'https://dummyjson.com';

  Future<List<ProductModel>> fetchProducts(
      {required int limit, required int skip}) async {
    final url = Uri.parse('\$base/products?limit=\$limit&skip=\$skip');
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body);
      final List list = data['products'] ?? [];
      return list
          .map<ProductModel>((e) => ProductModel.fromDummyJson(e))
          .toList();
    } else {
      throw Exception('Failed to fetch dummy products: \${resp.statusCode}');
    }
  }

  Future<ProductModel> fetchSingle(int id) async {
    final url = Uri.parse('\$base/products/\$id');
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body);
      return ProductModel.fromDummyJson(data);
    } else {
      throw Exception('Failed to fetch product: \${resp.statusCode}');
    }
  }
}
