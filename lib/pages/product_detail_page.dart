import 'package:flutter/material.dart';
import 'package:pertemuan10_2306050/models/product_model.dart';

class ProductDetailPage extends StatelessWidget {

  //membuat variabel untuk menampilkan data produk yang di pilih
  final ProductModel product;

  //contsraktor
  const ProductDetailPage({super.key, required this.product});

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Produk"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10,),
            Text("Rp ${product.price}"),
            const SizedBox(height: 10,),
            Text(product.description)
          ],
        ),
      ),
    );
  }
}