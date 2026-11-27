import 'package:flutter/material.dart';

import 'data/repositories/menu_repository.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key});

  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  // ViewModel dibuat di atas kedua halaman agar data pesanan dibagi bersama.
  late final MenuViewModel _viewModel = MenuViewModel(const MenuRepository());

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.orange, useMaterial3: true),
      home: HomeShell(viewModel: _viewModel),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _pilih(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final size = windowSizeOf(context);
        final jumlah = widget.viewModel.jumlahItem;

        final body = IndexedStack(
          index: _index,
          children: [
            MenuScreen(viewModel: widget.viewModel),
            PesananScreen(viewModel: widget.viewModel),
          ],
        );

        final iconPesanan = Badge(
          isLabelVisible: jumlah > 0,
          label: Text('$jumlah'),
          child: const Icon(Icons.receipt_long_outlined),
        );

        // HP: NavigationBar di bawah.
        if (size == WindowSize.compact) {
          return Scaffold(
            body: body,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _pilih,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.restaurant_menu),
                  label: 'Menu',
                ),
                NavigationDestination(icon: iconPesanan, label: 'Pesanan'),
              ],
            ),
          );
        }

        // Tablet / jendela lebar: NavigationRail di kiri.
        final extended = size == WindowSize.expanded;
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                // Dibungkus scroll agar rail tidak overflow saat landscape
                // pendek + text besar.
                LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: NavigationRail(
                          extended: extended,
                          selectedIndex: _index,
                          onDestinationSelected: _pilih,
                          labelType: extended
                              ? NavigationRailLabelType.none
                              : NavigationRailLabelType.all,
                          destinations: [
                            const NavigationRailDestination(
                              icon: Icon(Icons.restaurant_menu),
                              label: Text('Menu'),
                            ),
                            NavigationRailDestination(
                              icon: iconPesanan,
                              label: const Text('Pesanan'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          ),
        );
      },
    );
  }
}