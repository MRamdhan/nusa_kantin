import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  void _tambah(BuildContext context, MenuItem item) {
    viewModel.tambah(item);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${item.nama} ditambahkan ke pesanan'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  void _bukaDetailHp(BuildContext context, MenuItem item) {
    viewModel.pilihMenu(item);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => MenuDetail(
        menu: item,
        onTambah: () => _tambah(context, item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final size = windowSizeOf(context);
        final compact = size == WindowSize.compact;
        final items = viewModel.menuTampil;

        final Widget isi;
        if (compact) {
          isi = MenuList(
            items: items,
            onTap: (item) => _bukaDetailHp(context, item),
            onTambah: (item) => _tambah(context, item),
          );
        } else {
          final terpilih = viewModel.menuTerpilih;
          isi = Row(
            children: [
              Expanded(
                flex: 3,
                child: MenuGrid(
                  items: items,
                  selected: terpilih,
                  onSelect: viewModel.pilihMenu,
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                flex: 2,
                child: MenuDetail(
                  menu: terpilih,
                  onTambah: () {
                    if (terpilih != null) _tambah(context, terpilih);
                  },
                ),
              ),
            ],
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Menu Kantin')),
          body: SafeArea(
            child: Column(
              children: [
                _KategoriChips(viewModel: viewModel),
                Expanded(child: isi),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _KategoriChips extends StatelessWidget {
  const _KategoriChips({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    // Dibatasi 30% tinggi layar dan bisa di-scroll, supaya di landscape
    // dan text 200% bagian chip tidak menghabiskan seluruh layar.
    final maxTinggi = MediaQuery.sizeOf(context).height * 0.3;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxTinggi),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ChoiceChip(
                label: const Text('Semua'),
                selected: viewModel.kategoriTerpilih == null,
                onSelected: (_) => viewModel.pilihKategori(null),
              ),
              for (final k in viewModel.kategori)
                ChoiceChip(
                  label: Text(k),
                  selected: viewModel.kategoriTerpilih == k,
                  onSelected: (_) => viewModel.pilihKategori(k),
                ),
            ],
          ),
        ),
      ),
    );
  }
}