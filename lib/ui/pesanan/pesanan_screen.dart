import 'package:flutter/material.dart';

import '../core/format.dart';
import '../core/window_size.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final pesanan = viewModel.pesanan;

        return Scaffold(
          appBar: AppBar(title: const Text('Pesanan')),
          body: SafeArea(
            child: pesanan.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Belum ada pesanan.\nPilih menu terlebih dahulu.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : _isi(context, pesanan),
          ),
        );
      },
    );
  }

  Widget _isi(BuildContext context, List<PesananItem> pesanan) {
    final daftar = ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: pesanan.length,
      itemBuilder: (context, index) =>
          _PesananCard(item: pesanan[index], viewModel: viewModel),
    );
    final ringkasan = _Ringkasan(viewModel: viewModel);

    final landscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    final berdampingan = landscape || windowSizeOf(context) != WindowSize.compact;

    if (berdampingan) {
      // Landscape / layar lebar: daftar di kiri, ringkasan di kanan.
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: daftar),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: ringkasan,
            ),
          ),
        ],
      );
    }

    // Portrait HP: daftar di atas, ringkasan di bawah.
    return Column(
      children: [
        Expanded(child: daftar),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.4,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: ringkasan,
          ),
        ),
      ],
    );
  }
}

class _PesananCard extends StatelessWidget {
  const _PesananCard({required this.item, required this.viewModel});

  final PesananItem item;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.menu.nama, style: theme.textTheme.titleMedium),
            Text('${formatRupiah(item.menu.harga)} × ${item.jumlah}'),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  formatRupiah(item.subtotal),
                  style: theme.textTheme.titleSmall,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      tooltip: 'Kurangi',
                      onPressed: () => viewModel.kurangi(item.menu),
                    ),
                    Text('${item.jumlah}'),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      tooltip: 'Tambah',
                      onPressed: () => viewModel.tambah(item.menu),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Hapus',
                      onPressed: () => viewModel.hapus(item.menu),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Ringkasan extends StatelessWidget {
  const _Ringkasan({required this.viewModel});

  final MenuViewModel viewModel;

  void _pesan(BuildContext context) {
    viewModel.kosongkan();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Pesanan berhasil dikirim')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ringkasan', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text('Total (${viewModel.jumlahItem} item)'),
                Text(
                  formatRupiah(viewModel.totalHarga),
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: viewModel.kosongkan,
                  child: const Text('Kosongkan'),
                ),
                FilledButton(
                  onPressed: () => _pesan(context),
                  child: const Text('Pesan'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}