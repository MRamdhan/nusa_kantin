import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class PesananItem {
  PesananItem(this.menu, this.jumlah);

  final MenuItem menu;
  int jumlah;

  int get subtotal => menu.harga * jumlah;
}

class MenuViewModel extends ChangeNotifier {
  MenuViewModel(MenuRepository repository) : _menu = repository.getMenu();

  final List<MenuItem> _menu;
  final List<PesananItem> _pesanan = [];
  String? _kategoriTerpilih; // null = semua kategori
  MenuItem? _menuTerpilih;

  // ---------- Menu ----------
  List<String> get kategori => _menu.map((m) => m.kategori).toSet().toList();

  String? get kategoriTerpilih => _kategoriTerpilih;

  List<MenuItem> get menuTampil => _kategoriTerpilih == null
      ? List.unmodifiable(_menu)
      : List.unmodifiable(
          _menu.where((m) => m.kategori == _kategoriTerpilih),
        );

  MenuItem? get menuTerpilih => _menuTerpilih;

  void pilihKategori(String? kategori) {
    _kategoriTerpilih = kategori;
    notifyListeners();
  }

  void pilihMenu(MenuItem? item) {
    _menuTerpilih = item;
    notifyListeners();
  }

  // ---------- Pesanan ----------
  List<PesananItem> get pesanan => List.unmodifiable(_pesanan);

  int get totalHarga => _pesanan.fold(0, (sum, p) => sum + p.subtotal);

  int get jumlahItem => _pesanan.fold(0, (sum, p) => sum + p.jumlah);

  void tambah(MenuItem item) {
    final index = _pesanan.indexWhere((p) => p.menu.id == item.id);
    if (index == -1) {
      _pesanan.add(PesananItem(item, 1));
    } else {
      _pesanan[index].jumlah++;
    }
    notifyListeners();
  }

  void kurangi(MenuItem item) {
    final index = _pesanan.indexWhere((p) => p.menu.id == item.id);
    if (index == -1) return;
    if (_pesanan[index].jumlah > 1) {
      _pesanan[index].jumlah--;
    } else {
      _pesanan.removeAt(index);
    }
    notifyListeners();
  }

  void hapus(MenuItem item) {
    _pesanan.removeWhere((p) => p.menu.id == item.id);
    notifyListeners();
  }

  void kosongkan() {
    _pesanan.clear();
    notifyListeners();
  }
}