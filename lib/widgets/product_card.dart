import 'package:flutter/material.dart';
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
            const SizedBox(height: 5), 
            Text("Rp ${product.price}"),
            Text(product.description),
          ],
        ),
        
        leading: onEdit != null 
          ? IconButton(
              icon: const Icon(
                Icons.edit,
                color: Color.fromARGB(255, 16, 54, 175),
              ),
              // Panggil parameter onEdit
              onPressed: onEdit, 
            )
          : null, 
          
        trailing: onDelete != null
          ? IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.deepOrangeAccent,
              ),
              // Panggil parameter onDelete
              onPressed: onDelete, 
            )
          : null, 
      ),
    );
  }
}