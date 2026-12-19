import 'package:flutter/material.dart';

import 'login.dart';

class ProfileUserPage extends StatelessWidget {
  const ProfileUserPage({super.key});

  static const Color primary = Color(0xFF13796F);
  static const Color dark = Color(0xFF172033);

  void logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Profil Saya',
          style: TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // INFORMASI PROFIL
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 43,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: primary, size: 55),
                ),
                SizedBox(height: 14),
                Text(
                  'Nayla',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'nayla123@gmail.com',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Akun Saya',
            style: TextStyle(
              color: dark,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          _menu(
            context,
            Icons.person_outline,
            'Informasi Pribadi',
            'Lihat dan ubah informasi akun',
          ),
          _menu(
            context,
            Icons.location_on_outlined,
            'Alamat Pengiriman',
            'Atur alamat penerima',
          ),
          _menu(
            context,
            Icons.account_balance_wallet_outlined,
            'Metode Pembayaran',
            'Informasi pembayaran',
          ),
          _menu(
            context,
            Icons.favorite_border,
            'Wishlist',
            'Produk favorit kamu',
          ),

          const SizedBox(height: 18),

          const Text(
            'Bantuan dan Informasi',
            style: TextStyle(
              color: dark,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          _menu(
            context,
            Icons.help_outline,
            'Pusat Bantuan',
            'Bantuan penggunaan aplikasi',
          ),
          _menu(
            context,
            Icons.headset_mic_outlined,
            'Hubungi Kami',
            'Customer service Amerta Farma',
          ),
          _menu(
            context,
            Icons.star_border,
            'Beri Rating Aplikasi',
            'Bagikan penilaian kamu',
          ),
          _menu(
            context,
            Icons.group_add_outlined,
            'Undang Teman',
            'Ajak teman menggunakan Amerta Farma',
          ),

          const SizedBox(height: 20),

          // TOMBOL LOGOUT
          SizedBox(
            width: double.infinity,
            height: 55,
            child: OutlinedButton.icon(
              onPressed: () {
                logout(context);
              },
              icon: const Icon(Icons.logout),
              label: const Text(
                'Keluar',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menu(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E5E9)),
      ),
      child: ListTile(
        leading: Icon(icon, color: primary, size: 26),
        title: Text(
          title,
          style: const TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Color(0xFF687382),
        ),
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$title belum diaktifkan.')));
        },
      ),
    );
  }
}
