import 'package:flutter/material.dart';

import 'product_data.dart';
import 'search_product.dart';
import 'detail_product.dart';
import 'cart_product.dart';
import 'history_pemesanan.dart';
import 'profile_user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  int selectedIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Pereda Nyeri',
      'icon': Icons.medication_outlined,
      'color': const Color(0xFFFFF3D9),
      'text': const Color(0xFF96521B),
    },
    {
      'name': 'Vitamin',
      'icon': Icons.bolt_outlined,
      'color': const Color(0xFFE4F8F3),
      'text': const Color(0xFF17695F),
    },
    {
      'name': 'Lambung',
      'icon': Icons.favorite_border,
      'color': const Color(0xFFF1E9FF),
      'text': const Color(0xFF6338A5),
    },
    {
      'name': 'Lainnya',
      'icon': Icons.medical_services_outlined,
      'color': const Color(0xFFEAF2FF),
      'text': const Color(0xFF3158A5),
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Membuka halaman pencarian dengan kata kunci atau kategori
  void openSearch({String query = '', String category = 'Semua'}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SearchProductPage(initialQuery: query, initialCategory: category),
      ),
    );
  }

  // Membuka detail produk
  void openProduct(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailProductPage(product: product),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    // Mengambil produk dari product_data.dart
    final featuredProducts = products.take(4).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 25),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // HEADER
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/Logo.png',
                        width: 75,
                        height: 65,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.local_pharmacy,
                            size: 45,
                            color: Color(0xFF12635C),
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Amerta Farma',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF12635C),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          showMessage('Belum ada notifikasi baru.');
                        },
                        icon: const Icon(
                          Icons.notifications_none,
                          size: 30,
                          color: Color(0xFF647080),
                        ),
                      ),
                    ],
                  ),

                  // ALAMAT
                  const Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFF12635C),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Jl. Merdeka No. 12, Surabaya',
                        style: TextStyle(
                          color: Color(0xFF647080),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // SEARCH BAR
                  TextField(
                    controller: searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      openSearch(query: value.trim());
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari obat, vitamin, suplemen...',
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 29,
                        color: Color(0xFF647080),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          openSearch(query: searchController.text.trim());
                        },
                        icon: const Icon(
                          Icons.arrow_forward,
                          color: Color(0xFF12635C),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(color: Color(0xFFE2E5E9)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(color: Color(0xFFE2E5E9)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(
                          color: Color(0xFF12635C),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // PROMO
                  InkWell(
                    onTap: () {
                      showMessage('Promo gratis ongkir masih berupa demo.');
                    },
                    borderRadius: BorderRadius.circular(25),
                    child: Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: const Color(0xFF155E56),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gratis Ongkir',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Min. belanja Rp 50rb',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Klaim promo →',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.local_shipping_outlined,
                            color: Colors.white,
                            size: 65,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // JUDUL KATEGORI
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Kategori',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF151D2D),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          openSearch();
                        },
                        child: const Text(
                          'Lihat semua',
                          style: TextStyle(
                            color: Color(0xFF12635C),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // GRID KATEGORI
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.8,
                        ),
                    itemBuilder: (context, index) {
                      final category = categories[index];

                      return InkWell(
                        onTap: () {
                          openSearch(category: category['name'] as String);
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          decoration: BoxDecoration(
                            color: category['color'] as Color,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category['icon'] as IconData,
                                size: 29,
                                color: category['text'] as Color,
                              ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  category['name'] as String,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: category['text'] as Color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // FLASH SALE
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Produk Pilihan',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF12635C),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          openSearch();
                        },
                        child: const Text(
                          'Lihat semua',
                          style: TextStyle(
                            color: Color(0xFF12635C),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // DAFTAR PRODUK
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: featuredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.70,
                        ),
                    itemBuilder: (context, index) {
                      final product = featuredProducts[index];

                      return InkWell(
                        onTap: () => openProduct(product),
                        borderRadius: BorderRadius.circular(23),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(23),
                            border: Border.all(color: const Color(0xFFE3E6EA)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Image.network(
                                      product.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) {
                                        return Container(
                                          color: const Color(0xFFE8F0FA),
                                          child: const Center(
                                            child: Icon(
                                              Icons.medication,
                                              size: 55,
                                              color: Color(0xFF12635C),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(
                                product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF151D2D),
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                '${product.brand} · ${product.packaging}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF647080),
                                ),
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      formatRupiah(product.price),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF12635C),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (product.discount > 0) ...[
                                    const SizedBox(width: 5),
                                    Text(
                                      '-${product.discount}%',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF12635C),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF12635C),
        unselectedItemColor: const Color(0xFF647080),

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });

          if (index == 0) {
            // Kembali ke Beranda
            return;
          } else if (index == 1) {
            // Membuka halaman Pencarian
            openSearch();
          } else if (index == 2) {
            // Membuka halaman Keranjang
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartProductPage()),
            );
          } else if (index == 3) {
            // Membuka halaman Riwayat Pesanan
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HistoryPemesananPage(),
              ),
            );
          } else if (index == 4) {
            // Membuka halaman Profil Pengguna
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileUserPage()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}
