import 'package:flutter/material.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final newsList = [
      {
        'id': 1,
        'title': 'Peluncuran Produk Organik Terbaru',
        'description': 'Kami bangga mengumumkan peluncuran rangkaian produk organik berkualitas tinggi',
        'image': 'https://via.placeholder.com/400x250?text=News1',
        'date': '5 Januari 2024',
        'author': 'Admin BUMDes',
      },
      {
        'id': 2,
        'title': 'Promo Spesial Tahun Baru',
        'description': 'Dapatkan diskon hingga 50% untuk semua kategori produk pilihan',
        'image': 'https://via.placeholder.com/400x250?text=News2',
        'date': '1 Januari 2024',
        'author': 'Marketing Team',
      },
      {
        'id': 3,
        'title': 'Testimoni Kepuasan Pelanggan',
        'description': 'Ribuan pelanggan setia telah merasakan manfaat dari produk kami',
        'image': 'https://via.placeholder.com/400x250?text=News3',
        'date': '30 Desember 2023',
        'author': 'Customer Service',
      },
      {
        'id': 4,
        'title': 'Workshop Gratis untuk Masyarakat',
        'description': 'Bergabunglah dengan kami dalam workshop pelatihan keterampilan',
        'image': 'https://via.placeholder.com/400x250?text=News4',
        'date': '28 Desember 2023',
        'author': 'Admin BUMDes',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita & Pengumuman'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: () {
                // TODO: Navigate to detail page
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: Image.network(
                          news['image'] as String,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 200,
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.image, size: 60),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              news['title'] as String,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF212121),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            news['description'] as String,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF757575),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  news['date'] as String,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFFBDBDBD),
                                  ),
                                ),
                                Text(
                                  news['author'] as String,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF1B5E20),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
