import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();

  int selectedIndex = 0;
  String selectedCategory = '';

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Pereda Nyeri',
      'icon': Icons.medication_outlined,
      'color': Color(0xFFFFF3D9),
      'text': Color(0xFF96521B),
    },
    {
      'name': 'Antibiotik',
      'icon': Icons.shield_outlined,
      'color': Color(0xFFFFEEEE),
      'text': Color(0xFF9C2929),
    },
    {
      'name': 'Vitamin',
      'icon': Icons.bolt_outlined,
      'color': Color(0xFFE4F8F3),
      'text': Color(0xFF17695F),
    },
    {
      'name': 'Lambung',
      'icon': Icons.favorite_border,
      'color': Color(0xFFF1E9FF),
      'text': Color(0xFF6338A5),
    },
    {
      'name': 'Alergi',
      'icon': Icons.add,
      'color': Color(0xFFEAF2FF),
      'text': Color(0xFF3158A5),
    },
    {
      'name': 'Mata & THT',
      'icon': Icons.search,
      'color': Color(0xFFFFEAF3),
      'text': Color(0xFFA22A62),
    },
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Paracetamol 500mg',
      'brand': 'Generik',
      'type': 'strip (10 tab)',
      'price': 'Rp 3.500',
      'discount': '-22%',
      'icon': Icons.medication,
      'color': Color(0xFFE8F0FA),
    },
    {
      'name': 'Amoxicillin 500mg',
      'brand': 'Kimia Farma',
      'type': 'strip (10 kap)',
      'price': 'Rp 12.500',
      'discount': '-17%',
      'icon': Icons.medication_liquid,
      'color': Color(0xFFE3F5FF),
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void showProduct(Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(product['name']),
          content: Text(
            '${product['brand']} · ${product['type']}\n'
            'Harga: ${product['price']}\n\n'
            'Informasi produk masih berupa data contoh.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Tutup',
                style: TextStyle(color: Color(0xFF12635C)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                showMessage('Produk ditambahkan ke keranjang (demo).');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF12635C),
                foregroundColor: Colors.white,
              ),
              child: const Text('Tambah'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      return product['name'].toString().toLowerCase().contains(
        searchController.text.toLowerCase(),
      );
    }).toList();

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

                  // SEARCH
                  TextField(
                    controller: searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Cari obat, vitamin, suplemen...',
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 29,
                        color: Color(0xFF647080),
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
                    ),
                  ),

                  const SizedBox(height: 22),

                  // PROMO
                  InkWell(
                    onTap: () => showMessage('Promo gratis ongkir (demo).'),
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

                  const Text(
                    'Kategori',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF151D2D),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // KATEGORI
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.15,
                        ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = selectedCategory == category['name'];

                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedCategory = isSelected
                                ? ''
                                : category['name'];
                          });
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          decoration: BoxDecoration(
                            color: category['color'],
                            borderRadius: BorderRadius.circular(20),
                            border: isSelected
                                ? Border.all(
                                    color: const Color(0xFF12635C),
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category['icon'],
                                size: 29,
                                color: category['text'],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                category['name'],
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: category['text'],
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
                          'Flash Sale  ·  02:14:37',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF12635C),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          showMessage('Daftar produk lainnya belum tersedia.');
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

                  // PRODUK
                  if (filteredProducts.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(25),
                      child: Center(child: Text('Produk tidak ditemukan.')),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 0.73,
                          ),
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];

                        return InkWell(
                          onTap: () => showProduct(product),
                          borderRadius: BorderRadius.circular(23),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(23),
                              border: Border.all(
                                color: const Color(0xFFE3E6EA),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: product['color'],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      product['icon'],
                                      size: 65,
                                      color: const Color(0xFF12635C),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  product['name'],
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
                                  '${product['brand']} · ${product['type']}',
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
                                        product['price'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Color(0xFF12635C),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      product['discount'],
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF12635C),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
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

      // NAVIGASI BAWAH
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

          if (index != 0) {
            const names = ['Beranda', 'Cari', 'Keranjang', 'Pesanan', 'Akun'];
            showMessage('Halaman ${names[index]} belum dibuat.');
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
