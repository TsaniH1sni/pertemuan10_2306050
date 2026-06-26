import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:pertemuan10_2306050/models/product_model.dart';

class ProductCard extends StatelessWidget {
  // membuat variabel untuk parameter
  final ProductModel product;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  // konstruktor
  const ProductCard({
    super.key,
    required this.product, // Tambahkan koma di sini
    this.onEdit,         // Tambahkan koma di sini
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        
        
        
        
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            if (product.image != null && product.image!.isNotEmpty) ...[
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.memory(
                  base64Decode(product.image!),
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            const SizedBox(height: 5), 
            Text("Rp ${product.price}"),
            Text(product.description),
          ],
        ),
        
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onEdit != null)
              IconButton(
                icon: const Icon(
                  Icons.edit,
                  color: Color.fromARGB(255, 16, 54, 175),
                ),
                onPressed: onEdit, 
              ),
            if (onDelete != null)
              IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.deepOrangeAccent,
                ),
                onPressed: onDelete, 
              ),
          ],
        ), 
      ),
    );
  }
}