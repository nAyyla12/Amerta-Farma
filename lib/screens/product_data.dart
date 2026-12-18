import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String brand;
  final String packaging;
  final String category;
  final int price;
  final int discount;
  final String imageUrl;
  final String description;
  final double rating;
  final int stock;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.packaging,
    required this.category,
    required this.price,
    required this.discount,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.stock,
  });
}

const List<Product> products = [
  Product(
    id: 1,
    name: 'Paracetamol 500mg',
    brand: 'Generik',
    packaging: 'strip (10 tab)',
    category: 'Pereda Nyeri',
    price: 3500,
    discount: 22,
    imageUrl:
        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=700',
    description: 'Produk obat dengan kandungan paracetamol. Baca petunjuk dan informasi pada kemasan sebelum penggunaan.',
    rating: 4.8,
    stock: 120,
  ),
  Product(
    id: 2,
    name: 'Vitamin C 1000mg',
    brand: 'Vitacimin',
    packaging: 'tube (20 tab)',
    category: 'Vitamin',
    price: 8500,
    discount: 0,
    imageUrl:
        'https://images.unsplash.com/photo-1611930022073-b7a4ba5fcccd?w=700',
    description: 'Produk suplemen vitamin C. Perhatikan informasi komposisi dan aturan penggunaan pada kemasan.',
    rating: 4.9,
    stock: 85,
  ),
  Product(
    id: 3,
    name: 'Antasida Doen',
    brand: 'Generik',
    packaging: 'strip (10 tab)',
    category: 'Lambung',
    price: 4000,
    discount: 20,
    imageUrl:
        'https://images.unsplash.com/photo-1576602976047-174e57a47881?w=700',
    description: 'Produk antasida. Baca informasi produk dan petunjuk penggunaan pada kemasan.',
    rating: 4.7,
    stock: 95,
  ),
  Product(
    id: 4,
    name: 'Cetirizine 10mg',
    brand: 'Dexa Medica',
    packaging: 'strip (10 tab)',
    category: 'Lainnya',
    price: 6500,
    discount: 13,
    imageUrl: 'https://images.unsplash.com/photo-1550572017-edd951b55104?w=700',
    description: 'Informasi produk tersedia pada kemasan. Pastikan penggunaan sesuai petunjuk tenaga kesehatan.',
    rating: 4.8,
    stock: 60,
  ),
  Product(
    id: 5,
    name: 'Omeprazole 20mg',
    brand: 'Kalbe',
    packaging: 'strip (10 kap)',
    category: 'Lambung',
    price: 8000,
    discount: 16,
    imageUrl:
        'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=700',
    description: 'Informasi produk dan ketentuan penggunaannya dapat dilihat pada kemasan serta petunjuk tenaga kesehatan.',
    rating: 4.8,
    stock: 70,
  ),
  Product(
    id: 6,
    name: 'Vitamin B Complex',
    brand: 'Generik',
    packaging: 'strip (10 tab)',
    category: 'Vitamin',
    price: 5500,
    discount: 10,
    imageUrl:
        'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=700',
    description: 'Produk suplemen vitamin B kompleks. Perhatikan informasi pada kemasan.',
    rating: 4.6,
    stock: 45,
  ),
];

class CartItem {
  final Product product;
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }

  int get totalPrice => product.price * quantity;
}

class CartController {
  static final ValueNotifier<List<CartItem>> items =
      ValueNotifier<List<CartItem>>([]);

  static void addProduct(Product product, int quantity) {
    final currentItems = List<CartItem>.from(items.value);
    final index = currentItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      currentItems[index] = currentItems[index].copyWith(
        quantity: currentItems[index].quantity + quantity,
      );
    } else {
      currentItems.add(CartItem(product: product, quantity: quantity));
    }

    items.value = currentItems;
  }

  static void updateQuantity(Product product, int quantity) {
    final currentItems = List<CartItem>.from(items.value);
    final index = currentItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) return;

    if (quantity <= 0) {
      currentItems.removeAt(index);
    } else {
      currentItems[index] = currentItems[index].copyWith(quantity: quantity);
    }

    items.value = currentItems;
  }

  static void removeProduct(Product product) {
    items.value = items.value
        .where((item) => item.product.id != product.id)
        .toList();
  }

  static int get totalQuantity {
    return items.value.fold(0, (total, item) => total + item.quantity);
  }

  static int get subtotal {
    return items.value.fold(0, (total, item) => total + item.totalPrice);
  }
}

String formatRupiah(int amount) {
  final formatted = amount.toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (match) => '${match[1]}.',
  );

  return 'Rp $formatted';
}
