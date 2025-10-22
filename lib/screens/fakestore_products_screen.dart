import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../widgets/product_card_ui.dart';

class ProductListFakeStoreScreen extends StatefulWidget {
  const ProductListFakeStoreScreen({super.key});

  @override
  State<ProductListFakeStoreScreen> createState() =>
      _ProductListFakeStoreScreenState();
}

class _ProductListFakeStoreScreenState
    extends State<ProductListFakeStoreScreen> {
  List<ProductModel> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAll();
  }

  Future<void> fetchAll() async {
    final response =
        await http.get(Uri.parse('https://fakestoreapi.com/products'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body) as List;
      products = data.map((e) => ProductModel.fromFakeStore(e)).toList();
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Center(child: CircularProgressIndicator());
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisExtent: 110,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCardUI(product: products[index]);
      },
    );
  }
}
