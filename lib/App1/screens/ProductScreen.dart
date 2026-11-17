import 'package:flutter/material.dart';
import 'package:mobile_project/App1/services/ProductService.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  final ProductsService productsService = ProductsService();

  late Future<List<dynamic>> products;

  @override
  void initState() {
    super.initState();

    products = productsService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<dynamic>>(
        future: products,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          final productList =
              snapshot.data ?? [];

          if (productList.isEmpty) {
            return const Center(
              child: Text('No Products'),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(15),

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),

            itemCount: productList.length,

            itemBuilder: (context, index) {

              final product = productList[index];

              return Card(
                elevation: 5,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Column(
                  children: [

                    Expanded(
                      child: ClipRRect(
                        borderRadius:
                        const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),

                        child: Image.network(
                          product['thumbnail']
                              ?.toString() ??
                              '',

                          width: double.infinity,
                          fit: BoxFit.cover,

                          errorBuilder:
                              (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                size: 50,
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),

                      child: Text(
                        product['title']
                            ?.toString() ??
                            '',

                        maxLines: 2,

                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),

                      child: Text(
                        'Price : ${product['price']} SAR',

                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}