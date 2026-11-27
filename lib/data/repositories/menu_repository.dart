import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenu() => _data;

  static const List<MenuItem> _data = [
    MenuItem(
      id: 1,
      nama: 'Nasi Goreng Spesial',
      kategori: 'Makanan',
      harga: 15000,
      deskripsi: 'Nasi goreng dengan telur, ayam suwir, dan kerupuk.',
    ),
    MenuItem(
      id: 2,
      nama: 'Ayam Geprek',
      kategori: 'Makanan',
      harga: 17000,
      deskripsi: 'Ayam goreng tepung dengan sambal geprek level pedas pilihan.',
    ),
    MenuItem(
      id: 3,
      nama: 'Mie Ayam Bakso',
      kategori: 'Makanan',
      harga: 14000,
      deskripsi: 'Mie ayam dengan topping bakso dan sawi segar.',
    ),
    MenuItem(
      id: 4,
      nama: 'Soto Ayam',
      kategori: 'Makanan',
      harga: 13000,
      deskripsi: 'Soto ayam kuah kuning hangat dengan nasi dan koya.',
    ),
    MenuItem(
      id: 5,
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 4000,
      deskripsi: 'Teh manis dingin yang menyegarkan.',
    ),
    MenuItem(
      id: 6,
      nama: 'Es Jeruk',
      kategori: 'Minuman',
      harga: 6000,
      deskripsi: 'Perasan jeruk segar dengan es batu.',
    ),
    MenuItem(
      id: 7,
      nama: 'Kopi Susu Kampus',
      kategori: 'Minuman',
      harga: 10000,
      deskripsi: 'Kopi susu gula aren, favorit mahasiswa begadang.',
    ),
    MenuItem(
      id: 8,
      nama: 'Pisang Goreng',
      kategori: 'Camilan',
      harga: 8000,
      deskripsi: 'Pisang goreng krispi, isi lima potong.',
    ),
    MenuItem(
      id: 9,
      nama: 'Batagor',
      kategori: 'Camilan',
      harga: 10000,
      deskripsi: 'Batagor goreng dengan bumbu kacang dan kecap.',
    ),
    MenuItem(
      id: 10,
      nama: 'Roti Bakar Cokelat Keju',
      kategori: 'Camilan',
      harga: 12000,
      deskripsi: 'Roti bakar tebal dengan topping cokelat dan keju.',
    ),
  ];
}