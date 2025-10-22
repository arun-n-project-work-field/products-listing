import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class FakeStoreService {
  static const String base = 'https://fakestoreapi.com';

  Future<List<ProductModel>> fetchAll() async {
    final url = Uri.parse('\$base/products');
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      final List list = jsonDecode(resp.body);
      return list
          .map<ProductModel>((e) => ProductModel.fromFakeStore(e))
          .toList();
    } else {
      throw Exception(
          'Failed to fetch fakestore products: \${resp.statusCode}');
    }
  }
}
