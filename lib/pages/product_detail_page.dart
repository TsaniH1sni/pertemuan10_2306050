import 'package:flutter/material.dart';
import 'dart:convert';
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
            if (product.image != null && product.image!.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.memory(
                  base64Decode(product.image!),
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
            ],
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