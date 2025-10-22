import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../widgets/product_card_ui.dart';

class ProductListDummyJsonScreen extends StatefulWidget {
  const ProductListDummyJsonScreen({super.key});

  @override
  State<ProductListDummyJsonScreen> createState() =>
      _ProductListDummyJsonScreenState();
}

class _ProductListDummyJsonScreenState
    extends State<ProductListDummyJsonScreen> {
  List<ProductModel> products = [];
  int skip = 0;
  final int limit = 6;
  bool isLoading = false;
  bool allLoaded = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchProducts();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !isLoading &&
          !allLoaded) {
        fetchProducts();
      }
    });
  }

  Future<void> fetchProducts() async {
    setState(() => isLoading = true);
    final response = await http.get(
        Uri.parse('https://dummyjson.com/products?limit=$limit&skip=$skip'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List newProducts = data['products'] ?? [];
      if (newProducts.isEmpty) {
        allLoaded = true;
      } else {
        products.addAll(
            newProducts.map((e) => ProductModel.fromDummyJson(e)).toList());
        skip += limit;
      }
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GridView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisExtent: 110,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: products.length + (isLoading ? 1 : 0),
          itemBuilder: (context, index) {
            if (index < products.length) {
              return ProductCardUI(product: products[index]);
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ],
    );
  }
}
