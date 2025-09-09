import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart';
import '../models/penyakit_model.dart';

class PenyakitDetailScreen extends StatelessWidget {
  final PenyakitModel penyakit;

  const PenyakitDetailScreen({Key? key, required this.penyakit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.blue.shade700,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                penyakit.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              background: penyakit.gambar != null
                  ? CachedNetworkImage(
                      imageUrl: penyakit.gambar!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: Icon(Icons.error, size: 50, color: Colors.grey),
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(Icons.medical_services, size: 100, color: Colors.grey),
                      ),
                    ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: penyakit.kategori == 1 
                          ? Colors.red.shade100 
                          : Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      penyakit.kategori == 1 ? 'Penyakit Menular' : 'Penyakit Tidak Menular',
                      style: TextStyle(
                        color: penyakit.kategori == 1 
                            ? Colors.red.shade700 
                            : Colors.green.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Scientific Name
                  _buildInfoCard(
                    icon: Icons.science,
                    title: 'Nama Ilmiah',
                    content: penyakit.namaIlmiah,
                    color: Colors.purple,
                  ),
                  const SizedBox(height: 16),

                  // Transmission (only for infectious diseases)
                  if (penyakit.kategori == 1) ...[
                    _buildInfoCard(
                      icon: Icons.transfer_within_a_station,
                      title: 'Cara Penularan',
                      content: penyakit.penularan,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Description
                  _buildInfoCard(
                    icon: Icons.description,
                    title: 'Deskripsi',
                    content: penyakit.deskripsi,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 16),

                  // Reference
                  _buildInfoCard(
                    icon: Icons.link,
                    title: 'Referensi',
                    content: penyakit.referensi,
                    color: Colors.green,
                    isLink: true,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String content,
    required Color color,
    bool isLink = false,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SelectableText(
              content,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
            if (isLink) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: content));
                      // You could also implement URL launching here
                    },
                    icon: const Icon(Icons.copy, size: 16),
                    label: const Text('Salin Link'),
                    style: TextButton.styleFrom(
                      foregroundColor: color,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}