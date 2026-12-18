import 'package:flutter/material.dart';

import 'product_data.dart';
import 'detail_product.dart';

class SearchProductPage extends StatefulWidget {
  final String initialQuery;
  final String initialCategory;

  const SearchProductPage({
    super.key,
    this.initialQuery = '',
    this.initialCategory = 'Semua',
  });

  @override
  State<SearchProductPage> createState() => _SearchProductPageState();
}

class _SearchProductPageState extends State<SearchProductPage> {
  late final TextEditingController _searchController;

  late String selectedCategory;

  // true = harga termurah, false = harga termahal
  bool sortByPrice = true;

  final List<String> categories = [
    'Semua',
    'Pereda Nyeri',
    'Vitamin',
    'Lambung',
    'Lainnya',
  ];

  @override
  void initState() {
    super.initState();

    // Menerima kata kunci dari HomeScreen
    _searchController = TextEditingController(text: widget.initialQuery);

    // Menerima kategori dari HomeScreen
    selectedCategory = categories.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Semua';
  }

  // FILTER DAN PENGURUTAN PRODUK
  List<Product> get filteredProducts {
    final keyword = _searchController.text.toLowerCase().trim();

    // Filter berdasarkan nama, merek, dan kategori
    final result = products.where((product) {
      final searchMatch =
          product.name.toLowerCase().contains(keyword) ||
          product.brand.toLowerCase().contains(keyword);

      final categoryMatch =
          selectedCategory == 'Semua' || product.category == selectedCategory;

      return searchMatch && categoryMatch;
    }).toList();

    // Urutkan berdasarkan harga
    result.sort((a, b) {
      if (sortByPrice) {
        return a.price.compareTo(b.price);
      } else {
        return b.price.compareTo(a.price);
      }
    });

    return result;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final result = filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),

      // HEADER
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF172033)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Semua Produk',
          style: TextStyle(
            color: Color(0xFF172033),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          // SEARCH BAR
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (_) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Cari nama obat...',
                prefixIcon: const Icon(Icons.search, size: 28),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFE0E4E8)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFE0E4E8)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(
                    color: Color(0xFF13796F),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // CATEGORY FILTER
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  showCheckmark: false,
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  backgroundColor: Colors.white,
                  selectedColor: const Color(0xFFE2F7F2),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? const Color(0xFF12635C)
                        : const Color(0xFF46515F),
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFFE2F7F2)
                        : Colors.transparent,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                );
              },
            ),
          ),

          // JUMLAH PRODUK DAN URUTKAN
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${result.length} produk',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF596575),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      sortByPrice = !sortByPrice;
                    });
                  },
                  icon: Icon(
                    sortByPrice ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 18,
                  ),
                  label: Text(
                    sortByPrice ? 'Harga termurah' : 'Harga termahal',
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF596575),
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // DAFTAR PRODUK
          Expanded(
            child: result.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 55, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Produk tidak ditemukan',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    itemCount: result.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.70,
                        ),
                    itemBuilder: (context, index) {
                      final product = result[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailProductPage(product: product),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: const Color(0xFFE2E5E9)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // GAMBAR PRODUK
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Image.network(
                                      product.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) {
                                        return Container(
                                          color: const Color(0xFFE7F4F1),
                                          child: const Center(
                                            child: Icon(
                                              Icons.medication,
                                              size: 55,
                                              color: Color(0xFF13796F),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),

                              // NAMA PRODUK
                              Text(
                                product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF172033),
                                ),
                              ),

                              const SizedBox(height: 5),

                              // MEREK DAN KEMASAN
                              Text(
                                '${product.brand} · ${product.packaging}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF687382),
                                ),
                              ),

                              const SizedBox(height: 7),

                              // HARGA DAN DISKON
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      formatRupiah(product.price),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF12635C),
                                      ),
                                    ),
                                  ),

                                  if (product.discount > 0) ...[
                                    const SizedBox(width: 5),
                                    Text(
                                      '-${product.discount}%',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF12635C),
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
          ),
        ],
      ),
    );
  }
}
