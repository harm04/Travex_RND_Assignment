import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:travex/features/Products/widgets/product_card.dart';
import 'package:travex/features/Products/widgets/shimmer.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List products = [];
  bool isLoading = false;
  bool isLoadingMore = false;
  String? error;
  int currentPage = 1;
  final int limit = 10;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchProducts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Function to handle scroll events and load more products when reaching the bottom
  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreProducts();
    }
  }

  // Function to fetch products from the API
  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      setState(() {
        products = [];
        currentPage = 1;
        error = null;
      });
    }

    setState(() {
      isLoading = !refresh;
      error = null;
    });

    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products?limit=$limit'),
      );

      if (response.statusCode == 200) {
        final List newProducts = List.from(jsonDecode(response.body));
        setState(() {
          if (refresh) {
            products = newProducts;
          } else {
            products.addAll(newProducts);
          }
          isLoading = false;
        });
        print('Products fetched: ${products.length}');
      } else {
        setState(() {
          error = 'Failed to load products: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error fetching products: $e';
        isLoading = false;
      });
    }
  }

  // Function to load more products when the user scrolls to the bottom
  Future<void> _loadMoreProducts() async {
    if (isLoadingMore) return;

    setState(() {
      isLoadingMore = true;
    });

    try {
      currentPage++;
      final response = await http.get(
        Uri.parse(
          'https://fakestoreapi.com/products?limit=$limit&page=$currentPage',
        ),
      );

      if (response.statusCode == 200) {
        final List newProducts = List.from(jsonDecode(response.body));
        setState(() {
          products.contains(newProducts) ? null : products.addAll(newProducts);
          isLoadingMore = false;
        });
      } else {
        setState(() {
          isLoadingMore = false;
          currentPage--; // Reset page number on error
        });
      }
    } catch (e) {
      setState(() {
        isLoadingMore = false;
        currentPage--; // Reset page number on error
      });
    }
  }

  Widget _buildLoadingMoreWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Center(
        child: SpinKitThreeBounce(color: Colors.blue, size: 20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: RefreshIndicator(
        onRefresh: () => fetchProducts(refresh: true),
        child: isLoading
            ? ShimmerWidget()
            : error != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(error!),
                ),
              )
            : products.isEmpty
            ? Center(child: Text('No Products Available'))
            : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: products.length + (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == products.length) {
                    return _buildLoadingMoreWidget();
                  }

                  final product = products[index];
                  return ProductCard(product: product);
                },
              ),
      ),
    );
  }
}
