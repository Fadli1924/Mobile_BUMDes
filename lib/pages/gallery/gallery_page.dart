import 'package:flutter/material.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  int _selectedCategory = 0;
  final categories = ['Semua', 'Event', 'Produksi', 'Komunitas', 'Lainnya'];

  final galleryItems = [
    {
      'id': 1,
      'title': 'Event Launching Produk 2024',
      'category': 'Event',
      'image': 'https://via.placeholder.com/300x300?text=Event1',
    },
    {
      'id': 2,
      'title': 'Proses Produksi Madu',
      'category': 'Produksi',
      'image': 'https://via.placeholder.com/300x300?text=Produksi1',
    },
    {
      'id': 3,
      'title': 'Pertemuan Komunitas',
      'category': 'Komunitas',
      'image': 'https://via.placeholder.com/300x300?text=Komunitas1',
    },
    {
      'id': 4,
      'title': 'Workshop Pelatihan',
      'category': 'Event',
      'image': 'https://via.placeholder.com/300x300?text=Workshop1',
    },
    {
      'id': 5,
      'title': 'Panen Padi Organik',
      'category': 'Produksi',
      'image': 'https://via.placeholder.com/300x300?text=Panen1',
    },
    {
      'id': 6,
      'title': 'Gathering Tim BUMDes',
      'category': 'Komunitas',
      'image': 'https://via.placeholder.com/300x300?text=Team1',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeri Foto'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: Column(
        children: [
          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(categories[index]),
                    selected: _selectedCategory == index,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = index;
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFF1B5E20),
                    side: BorderSide(
                      color: _selectedCategory == index
                          ? const Color(0xFF1B5E20)
                          : Colors.grey.shade300,
                    ),
                    labelStyle: TextStyle(
                      color: _selectedCategory == index
                          ? Colors.white
                          : const Color(0xFF212121),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          // Gallery Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: galleryItems.length,
              itemBuilder: (context, index) {
                final item = galleryItems[index];
                return GestureDetector(
                  onTap: () {
                    // TODO: Show full screen image
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item['image'] as String,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.image, size: 60),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.5),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 12,
                          right: 12,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['category'] as String,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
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
