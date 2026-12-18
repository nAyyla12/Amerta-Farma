import 'package:flutter/material.dart';

import 'homescreen.dart';
import 'order_data.dart';
import 'track_product.dart';
import 'product_data.dart';

class DetailPemesananPage extends StatelessWidget {
  final Order order;

  const DetailPemesananPage({super.key, required this.order});

  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2F7F2),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: const BoxDecoration(
                            color: primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 65,
                          ),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'Pesanan Berhasil!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF12635C),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Pesananmu telah diterima dan akan '
                          'diproses oleh apotek.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF39766E),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFE2E5E9)),
                    ),
                    child: Column(
                      children: [
                        _detailRow('No. Pesanan', order.orderNumber),
                        const SizedBox(height: 18),
                        _detailRow('Pembayaran', order.paymentMethod),
                        const SizedBox(height: 18),
                        _detailRow('Pengiriman', order.shippingName),
                        const SizedBox(height: 18),
                        _detailRow(
                          'Subtotal produk',
                          formatRupiah(order.subtotal),
                        ),
                        const SizedBox(height: 18),
                        _detailRow(
                          'Ongkos kirim',
                          formatRupiah(order.shippingCost),
                        ),
                        const Divider(height: 28),
                        _detailRow(
                          'Total',
                          formatRupiah(order.total),
                          green: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2F7F2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.local_shipping_outlined,
                          color: primary,
                          size: 35,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pengiriman ${order.shippingName}',
                                style: const TextStyle(
                                  color: Color(0xFF12635C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                order.shippingName == 'Ekspres'
                                    ? 'Estimasi tiba dalam 2 jam'
                                    : 'Estimasi tiba 1–3 hari kerja',
                                style: const TextStyle(
                                  color: Color(0xFF39766E),
                                  fontSize: 15,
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
            ),

            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              color: Colors.white,
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TrackProductPage(order: order),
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
                        'Lacak Pesanan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                          (route) => false,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF12635C),
                        side: const BorderSide(color: Color(0xFFE2E5E9)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'Kembali ke Beranda',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool green = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFF596575), fontSize: 15),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: green ? primary : dark,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}
