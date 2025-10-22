import 'package:flutter/material.dart';
import 'package:carousel_indicator/carousel_indicator.dart';
import '../models/product_model.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({Key? key, required this.product})
      : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  double get discountedPrice {
    if (widget.product.discountPercentage > 0) {
      return widget.product.price *
          (1 - widget.product.discountPercentage / 100);
    }
    return widget.product.price;
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (product.images.isNotEmpty)
                Column(
                  children: [
                    SizedBox(
                      height: 280,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: product.images.length,
                        onPageChanged: (index) =>
                            setState(() => _currentIndex = index),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: NetworkImage(product.images[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    CarouselIndicator(
                      count: product.images.length,
                      index: _currentIndex,
                      color: Colors.grey.shade400,
                      activeColor: Colors.blueAccent,
                      width: 10,
                      height: 10,
                    ),
                  ],
                ),
              const SizedBox(height: 20),
              Text(
                product.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (product.discountPercentage > 0) ...[
                    Text(
                      "\$${product.price.toStringAsFixed(2)}",
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "\$${discountedPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  ] else
                    Text(
                      "\$${product.price.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber.shade700, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    product.rating.toString(),
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Stock: ${product.stock}",
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
              const Divider(height: 30),
              _infoTile("Category", product.category),
              _infoTile("Discount", "${product.discountPercentage}%"),
              _infoTile("Warranty Information",
                  product.warrantyInfo ?? "1 Year Warranty"),
              _infoTile("Shipping Information",
                  product.shippingInfo ?? "Free shipping within 5–7 days"),
              _infoTile(
                  "Return Policy", product.returnPolicy ?? "7-day easy return"),
              _infoTile("Minimum Order Quantity",
                  product.minOrderQuantity?.toString() ?? "1"),
              const Divider(height: 30),
              const Text(
                "Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                product.description,
                style: const TextStyle(fontSize: 15, color: Colors.black87),
              ),
              const Divider(height: 30),
              const Text(
                "Reviews",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              if (product.reviews != null && product.reviews!.isNotEmpty)
                ...product.reviews!.map((review) => ListTile(
                      leading:
                          const Icon(Icons.person, color: Colors.blueAccent),
                      title: Text(review['reviewerName'] ?? 'Anonymous'),
                      subtitle: Text(review['comment'] ?? ''),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          5,
                          (i) => Icon(
                            Icons.star,
                            size: 16,
                            color:
                                i < ((review['rating'] ?? 0).toDouble().round())
                                    ? Colors.amber
                                    : Colors.grey,
                          ),
                        ),
                      ),
                    )),
              if (product.reviews == null || product.reviews!.isEmpty)
                const Text(
                  "No reviews available.",
                  style: TextStyle(color: Colors.grey),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              value,
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
