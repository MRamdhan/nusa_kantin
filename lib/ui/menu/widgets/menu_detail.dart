import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/format.dart';

/// Panel detail menu. Layout-nya bergantung pada lebar yang diberikan
/// induknya (bukan lebar layar), makanya memakai LayoutBuilder.
class MenuDetail extends StatelessWidget {
  const MenuDetail({super.key, required this.menu, required this.onTambah});

  final MenuItem? menu;
  final VoidCallback onTambah;

  @override
  Widget build(BuildContext context) {
    final item = menu;
    if (item == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pilih menu untuk melihat detail',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final lebar = constraints.maxWidth >= 360;

        final gambar = CircleAvatar(
          radius: 40,
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.restaurant,
            size: 40,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        );

        final info = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.nama, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Chip(label: Text(item.kategori)),
                Text(
                  formatRupiah(item.harga),
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
          ],
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (lebar)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gambar,
                    const SizedBox(width: 16),
                    Expanded(child: info),
                  ],
                )
              else ...[
                gambar,
                const SizedBox(height: 12),
                info,
              ],
              const SizedBox(height: 16),
              Text(item.deskripsi, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onTambah,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Tambah'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}