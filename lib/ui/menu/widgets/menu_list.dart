import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/format.dart';

class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.items,
    required this.onTap,
    required this.onTambah,
  });

  final List<MenuItem> items;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onTambah;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          title: Text(item.nama),
          subtitle: Text('${item.kategori} • ${formatRupiah(item.harga)}'),
          trailing: IconButton(
            icon: const Icon(Icons.add_shopping_cart),
            tooltip: 'Tambah ke pesanan',
            onPressed: () => onTambah(item),
          ),
          onTap: () => onTap(item),
        );
      },
    );
  }
}