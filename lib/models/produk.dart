import 'exceptions.dart';

abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga; // private: tidak bisa diakses produk.harga = -5000 dari luar
  int _stok;
  bool tersedia;
  double hitungPajak() => _harga * 0.10; // pajak makanan 10%

  Produk(this.kode, this.nama, this.kategori, this._harga, this._stok)
      : tersedia = _stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga, int stok)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(String kode, String nama, String kategori, double harga, int
  stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);

// Getter: cara BACA _harga dari luar class.
  double get harga => _harga;

// Setter: cara UBAH _harga dari luar class, sekaligus tempat validasi.
  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }
  String? catatan; // tidak semua produk punya catatan
  DateTime? waktuRestockTerakhir; // null sampai produk pernah direstok
  void kurangiStok(int jumlah) {
    if (jumlah > _stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
      );
    }
    _stok -= jumlah;
    tersedia = _stok > 0;
  }
  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    waktuRestockTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
  }
  int get stok => _stok;
// ... method tampilkanInfo, tambahStok, aturDiskon, cetakStruk dariPertemuan 3
// tetap ada di sini, sesuaikan referensi 'harga'/'stok' jadi getter diatas.
}