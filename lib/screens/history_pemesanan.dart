import 'package:flutter/material.dart';

import 'order_data.dart';
import 'track_product.dart';
import 'product_data.dart';

class HistoryPemesananPage extends StatefulWidget {
  const HistoryPemesananPage({super.key});

  @override
  State<HistoryPemesananPage> createState() => _HistoryPemesananPageState();
}

class _HistoryPemesananPageState extends State<HistoryPemesananPage> {
  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);

  final List<String> categories = ['Semua', 'Diproses', 'Dikirim', 'Selesai'];

  String selectedCategory = 'Semua';

  @override
  void initState() {
    super.initState();
    addSampleOrders();
  }

  void addSampleOrders() {
    if (OrderController.orders.value.isNotEmpty) return;
    if (products.length < 3) return;

    final now = DateTime.now();

    OrderController.orders.value = [
      Order(
        orderNumber: 'AMF-DEMO-003',
        items: [CartItem(product: products[2], quantity: 1)],
        subtotal: 32000,
        shippingCost: 10000,
        shippingName: 'Regular',
        total: 42000,
        paymentMethod: 'QRIS',
        createdAt: now.subtract(const Duration(days: 1)),
        status: 'Selesai',
      ),
      Order(
        orderNumber: 'AMF-DEMO-002',
        items: [CartItem(product: products[1], quantity: 1)],
        subtotal: 25000,
        shippingCost: 10000,
        shippingName: 'Regular',
        total: 35000,
        paymentMethod: 'Transfer BCA',
        createdAt: now.subtract(const Duration(days: 2)),
        status: 'Dikirim',
      ),
      Order(
        orderNumber: 'AMF-DEMO-001',
        items: [CartItem(product: products[0], quantity: 1)],
        subtotal: 15000,
        shippingCost: 10000,
        shippingName: 'Regular',
        total: 25000,
        paymentMethod: 'GoPay',
        createdAt: now.subtract(const Duration(days: 3)),
        status: 'Diproses',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: dark, size: 22),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Pesanan Saya',
          style: TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: categories.map((category) {
                final selected = selectedCategory == category;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        color: selected ? primary : const Color(0xFFF0F2F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        category,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF687382),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          Expanded(
            child: ValueListenableBuilder<List<Order>>(
              valueListenable: OrderController.orders,
              builder: (context, orders, _) {
                final filteredOrders = selectedCategory == 'Semua'
                    ? orders
                    : orders
                          .where((order) => order.status == selectedCategory)
                          .toList();

                if (filteredOrders.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.receipt_long_outlined,
                            size: 75,
                            color: Color(0xFFB7C0C9),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            selectedCategory == 'Semua'
                                ? 'Belum ada pesanan'
                                : 'Belum ada pesanan $selectedCategory',
                            style: const TextStyle(
                              color: dark,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'Pesanan yang kamu buat akan muncul di sini.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF687382)),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredOrders.length,
                  itemBuilder: (context, index) {
                    final order = filteredOrders[index];
                    final firstItem = order.items.first;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE2E5E9)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'AMERTA FARMA',
                                style: TextStyle(
                                  color: dark,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              _statusBadge(order.status),
                            ],
                          ),

                          const Divider(height: 25),

                          Text(
                            order.orderNumber,
                            style: const TextStyle(
                              color: Color(0xFF687382),
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  firstItem.product.imageUrl,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 70,
                                    height: 70,
                                    color: const Color(0xFFE2F7F2),
                                    child: const Icon(
                                      Icons.medication,
                                      color: primary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      firstItem.product.name,
                                      style: const TextStyle(
                                        color: dark,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '${firstItem.quantity} produk'
                                      '${order.items.length > 1 ? ' dan ${order.items.length - 1} produk lainnya' : ''}',
                                      style: const TextStyle(
                                        color: Color(0xFF687382),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const Divider(height: 25),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total pembayaran',
                                style: TextStyle(
                                  color: Color(0xFF687382),
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                formatRupiah(order.total),
                                style: const TextStyle(
                                  color: primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TrackProductPage(order: order),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: primary,
                                side: const BorderSide(color: primary),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Lihat Pesanan',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case 'Dikirim':
        color = Colors.blue;
        break;
      case 'Selesai':
        color = Colors.green;
        break;
      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
