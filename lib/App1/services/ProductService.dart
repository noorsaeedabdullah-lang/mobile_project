import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobile_project/App1/data/connection.dart';

class ProductsService {

  Future<List<dynamic>> getProducts() async {

    final url = Uri.parse(ConnectionString.Products);

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> products =
      data['products'] as List<dynamic>;

      return products;

    } else {

      throw Exception(
        'Failed to load Data ${response.statusCode}',
      );

    }
  }
}