import 'package:flutter/material.dart';

import 'product_data.dart';
import 'billing_product.dart';

class CheckoutProductPage extends StatefulWidget {
  const CheckoutProductPage({super.key});

  @override
  State<CheckoutProductPage> createState() => _CheckoutProductPageState();
}

class _CheckoutProductPageState extends State<CheckoutProductPage> {
  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);
  static const Color muted = Color(0xFF687382);
  static const Color background = Color(0xFFF8F9FC);

  String selectedShipping = 'Ekspres';

  int get shippingCost => selectedShipping == 'Ekspres' ? 12000 : 7000;

  int get subtotal => CartController.subtotal;

  int get total => subtotal + shippingCost;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<CartItem>>(
      valueListenable: CartController.items,
      builder: (context, cartItems, _) {
        final currentSubtotal = cartItems.fold<int>(
          0,
          (sum, item) => sum + item.totalPrice,
        );

        final currentTotal = currentSubtotal + shippingCost;

        if (cartItems.isEmpty) {
          return Scaffold(
            backgroundColor: background,
            appBar: AppBar(title: const Text('Checkout')),
            body: const Center(child: Text('Keranjang kamu masih kosong.')),
          );
        }

        return Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: dark),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'Checkout',
              style: TextStyle(color: dark, fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // ALAMAT PENGIRIMAN
              _sectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Alamat Pengiriman',
                          style: TextStyle(
                            color: primary,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Ubah',
                          style: TextStyle(
                            color: primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Pelanggan Amerta Farma',
                      style: TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Alamat pengiriman belum diatur. '
                      'Silakan sesuaikan dengan alamat penerima.',
                      style: TextStyle(color: muted, fontSize: 15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Apotek AMERTA FARMA',
                style: TextStyle(
                  color: dark,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // DAFTAR PRODUK DARI KERANJANG
              ...cartItems.map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE2E5E9)),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          item.product.imageUrl,
                          width: 78,
                          height: 78,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 78,
                            height: 78,
                            color: const Color(0xFFE2F7F2),
                            child: const Icon(Icons.medication, color: primary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: const TextStyle(
                                color: dark,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '${item.quantity} × '
                              '${formatRupiah(item.product.price)}',
                              style: const TextStyle(
                                color: muted,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        formatRupiah(item.totalPrice),
                        style: const TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 12),

              const Text(
                'Pilih Pengiriman',
                style: TextStyle(
                  color: dark,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _shippingOption(
                title: 'Ekspres',
                description: 'Tiba dalam 2 jam',
                price: 12000,
              ),

              const SizedBox(height: 12),

              _shippingOption(
                title: 'Reguler',
                description: 'Tiba 1–3 hari kerja',
                price: 7000,
              ),

              const SizedBox(height: 20),

              _sectionCard(
                child: Column(
                  children: [
                    _priceRow('Subtotal produk', formatRupiah(currentSubtotal)),
                    const SizedBox(height: 12),
                    _priceRow('Ongkos kirim', formatRupiah(shippingCost)),
                  ],
                ),
              ),
            ],
          ),

          bottomNavigationBar: SafeArea(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _priceRow(
                    'Total pembayaran',
                    formatRupiah(currentTotal),
                    bold: true,
                    green: true,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BillingProductPage(
                              subtotal: currentSubtotal,
                              shippingCost: shippingCost,
                              shippingName: selectedShipping,
                              total: currentTotal,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'Pilih Pembayaran',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _shippingOption({
    required String title,
    required String description,
    required int price,
  }) {
    final selected = selectedShipping == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedShipping = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE2F7F2) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? primary : const Color(0xFFE2E5E9),
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_circle : Icons.circle_outlined,
              color: selected ? primary : Colors.grey,
              size: 25,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: dark,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(color: muted, fontSize: 15),
                  ),
                ],
              ),
            ),
            Text(
              formatRupiah(price),
              style: const TextStyle(
                color: primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E5E9)),
      ),
      child: child,
    );
  }

  Widget _priceRow(
    String label,
    String price, {
    bool bold = false,
    bool green = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: green ? primary : muted,
            fontSize: 16,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          price,
          style: TextStyle(
            color: green ? primary : dark,
            fontSize: 17,
            fontWeight: bold ? FontWeight.bold : FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
