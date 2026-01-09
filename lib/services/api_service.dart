import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {

  // Pastikan IP ini sesuai dengan IP Laptop/Komputer kamu saat ini
  final String baseUrl = "http://192.168.18.182:3000/products"; 

  // GET (List Data)
  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      // PERBAIKAN DI SINI:
      // 1. Decode response body sebagai Map (karena diawali kurung kurawal {})
      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      // 2. Ambil List dari key 'data'
      final List<dynamic> dataList = jsonResponse['data'];

      // 3. Mapping data tersebut ke model Product
      return dataList.map((data) => Product.fromJson(data)).toList();
    } else {
      throw Exception('Gagal load data');
    }
  }

  // POST (Tambah Data)
  Future<bool> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );
    return response.statusCode == 201 || response.statusCode == 200;
  }

  // PUT (Edit Data)
  Future<bool> updateProduct(int id, Product product) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );
    return response.statusCode == 200;
  }

  // DELETE (Hapus Data)
  Future<bool> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    return response.statusCode == 200;
  }
}