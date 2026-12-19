import 'package:flutter/material.dart';

import 'homescreen.dart';
import 'order_data.dart';

class TrackProductPage extends StatelessWidget {
  final Order order;

  const TrackProductPage({super.key, required this.order});

  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);
  static const Color muted = Color(0xFF687382);

  int get activeStep {
    switch (order.status) {
      case 'Dikirim':
        return 3;
      case 'Selesai':
        return 4;
      default:
        return 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      {
        'title': 'Pesanan dibuat',
        'description': 'Pesanan berhasil diterima.',
        'icon': Icons.receipt_long,
      },
      {
        'title': 'Diproses apotek',
        'description': 'Apotek sedang menyiapkan pesanan.',
        'icon': Icons.medication_outlined,
      },
      {
        'title': 'Pesanan dikemas',
        'description': 'Produk sedang dikemas dengan aman.',
        'icon': Icons.inventory_2_outlined,
      },
      {
        'title': 'Dalam pengiriman',
        'description': 'Pesanan sedang diantar ke alamatmu.',
        'icon': Icons.local_shipping_outlined,
      },
      {
        'title': 'Pesanan selesai',
        'description': 'Pesanan telah sampai.',
        'icon': Icons.check_circle_outline,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: primary, size: 27),
          tooltip: 'Kembali ke Beranda',
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
              (route) => false,
            );
          },
        ),
        title: const Text(
          'Lacak Pesanan',
          style: TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Status Pesanan',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 8),
                Text(
                  order.status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Nomor pesanan: ${order.orderNumber}',
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pengiriman ${order.shippingName}',
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Perjalanan Pesanan',
            style: TextStyle(
              color: dark,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ...List.generate(steps.length, (index) {
            final completed = index <= activeStep;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        color: completed ? primary : const Color(0xFFE5E8EC),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        steps[index]['icon'] as IconData,
                        color: completed ? Colors.white : Colors.grey,
                        size: 22,
                      ),
                    ),
                    if (index != steps.length - 1)
                      Container(
                        width: 2,
                        height: 55,
                        color: index < activeStep
                            ? primary
                            : const Color(0xFFDDE1E6),
                      ),
                  ],
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[index]['title'] as String,
                          style: TextStyle(
                            color: completed ? dark : muted,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          steps[index]['description'] as String,
                          style: const TextStyle(color: muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E5E9)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan Pembayaran',
                  style: TextStyle(
                    color: dark,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 12),
                Text('Metode: ${order.paymentMethod}'),
                const SizedBox(height: 8),
                Text(
                  'Total: ${formatTrackRupiah(order.total)}',
                  style: const TextStyle(
                    color: primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String formatTrackRupiah(int amount) {
  return 'Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]}.')}';
}
