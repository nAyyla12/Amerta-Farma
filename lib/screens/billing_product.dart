import 'package:flutter/material.dart';

import 'product_data.dart';
import 'order_data.dart';
import 'detail_pemesanan.dart';

class BillingProductPage extends StatefulWidget {
  final int subtotal;
  final int shippingCost;
  final String shippingName;
  final int total;

  const BillingProductPage({
    super.key,
    required this.subtotal,
    required this.shippingCost,
    required this.shippingName,
    required this.total,
  });

  @override
  State<BillingProductPage> createState() => _BillingProductPageState();
}

class _BillingProductPageState extends State<BillingProductPage> {
  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);
  static const Color muted = Color(0xFF687382);

  String selectedPayment = 'QRIS';

  final List<Map<String, String>> paymentMethods = [
    {'name': 'QRIS', 'description': 'Scan QR dari aplikasi pembayaran'},
    {'name': 'Transfer BCA', 'description': 'Virtual Account BCA'},
    {'name': 'GoPay', 'description': 'Saldo GoPay kamu'},
    {'name': 'OVO', 'description': 'Saldo OVO kamu'},
    {'name': 'Bayar di Tempat', 'description': 'Bayar saat diterima'},
  ];

  void processPayment() {
    // Mengambil data produk dari keranjang
    final orderItems = List<CartItem>.from(CartController.items.value);

    // Memastikan keranjang tidak kosong
    if (orderItems.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Keranjang masih kosong.')));
      return;
    }

    // Membuat data pesanan baru
    final now = DateTime.now();

    final order = Order(
      orderNumber: 'AMF-${now.millisecondsSinceEpoch}',
      items: orderItems,
      subtotal: widget.subtotal,
      shippingCost: widget.shippingCost,
      shippingName: widget.shippingName,
      total: widget.total,
      paymentMethod: selectedPayment,
      createdAt: now,
    );

    // Menyimpan pesanan ke riwayat
    OrderController.addOrder(order);

    // Mengosongkan keranjang setelah pesanan dibuat
    CartController.items.value = [];

    // Berpindah ke halaman detail pesanan
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DetailPemesananPage(order: order)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: dark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pilih Pembayaran',
          style: TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // TOTAL TAGIHAN
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF12635C),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total yang harus dibayar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  formatPaymentRupiah(widget.total),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Termasuk ongkir '
                  '${formatPaymentRupiah(widget.shippingCost)}',
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Metode Pembayaran',
            style: TextStyle(
              color: dark,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          ...paymentMethods.map((method) {
            final name = method['name']!;
            final description = method['description']!;
            final selected = selectedPayment == name;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedPayment = name;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 17,
                ),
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
                            name,
                            style: const TextStyle(
                              color: dark,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            description,
                            style: const TextStyle(color: muted, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFE2F7F2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: primary, size: 32),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pembayaran aman',
                        style: TextStyle(
                          color: Color(0xFF12635C),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Metode dan jumlah ditampilkan '
                        'sebelum membayar.',
                        style: TextStyle(
                          color: Color(0xFF39766E),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.white,
          child: SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: processPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                'Bayar Sekarang · '
                '${formatPaymentRupiah(widget.total)}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String formatPaymentRupiah(int amount) {
  return 'Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]}.')}';
}
