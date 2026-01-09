import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_form_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Rp ${product.price}", style: TextStyle(fontSize: 20, color: Colors.green)),
            SizedBox(height: 20),
            Text("Deskripsi:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(product.description),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.edit),
                label: Text("Edit Produk"),
                onPressed: () async {
                  // Pindah ke Form Edit
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductFormScreen(product: product),
                    ),
                  );
                  // Jika ada perubahan, kembali ke halaman list agar refresh
                  if (result == true) {
                    Navigator.pop(context, true);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}