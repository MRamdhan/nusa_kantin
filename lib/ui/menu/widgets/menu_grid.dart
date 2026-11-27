import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/format.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelect,
  });

  final List<MenuItem> items;
  final MenuItem? selected;
  final ValueChanged<MenuItem> onSelect;

  @override
  Widget build(BuildContext context) {
    // Tinggi kartu ikut membesar saat ukuran teks diperbesar,
    // supaya tidak overflow di text scale 200%.
    final textScale =
        math.max(1.0, MediaQuery.textScalerOf(context).scale(16) / 16);
    final theme = Theme.of(context);

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 130 * textScale,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = selected?.id == item.id;

        return Card(
          clipBehavior: Clip.antiAlias,
          color: isSelected ? theme.colorScheme.primaryContainer : null,
          child: InkWell(
            onTap: () => onSelect(item),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.kategori,
                    style: theme.textTheme.labelSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.nama,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    formatRupiah(item.harga),
                    style: theme.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}