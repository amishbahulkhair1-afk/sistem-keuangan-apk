class DonationItemModel {
  final int id;
  final String tanggal;
  final String namaDonatur;
  final String kategoriBarang;
  final String namaBarang;
  final double jumlah;
  final String satuan;
  final double estimasiNilai;
  final String? keterangan;
  final int? categoryId;
  final String posProgram;
  final String? buktiFoto;

  DonationItemModel({
    required this.id,
    required this.tanggal,
    required this.namaDonatur,
    required this.kategoriBarang,
    required this.namaBarang,
    required this.jumlah,
    required this.satuan,
    required this.estimasiNilai,
    this.keterangan,
    this.categoryId,
    this.posProgram = 'Umum',
    this.buktiFoto,
  });

  factory DonationItemModel.fromJson(Map<String, dynamic> json) {
    return DonationItemModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      tanggal: json['tanggal']?.toString() ?? '-',
      namaDonatur: json['nama_donatur']?.toString() ?? 'Hamba Allah',
      kategoriBarang: json['kategori_barang']?.toString() ?? 'Material Bangunan',
      namaBarang: json['nama_barang']?.toString() ?? '-',
      jumlah: double.tryParse(json['jumlah']?.toString() ?? '0') ?? 0.0,
      satuan: json['satuan']?.toString() ?? 'Unit',
      estimasiNilai: double.tryParse(json['estimasi_nilai']?.toString() ?? '0') ?? 0.0,
      keterangan: json['keterangan']?.toString(),
      categoryId: json['category_id'] != null
          ? int.tryParse(json['category_id'].toString())
          : null,
      posProgram: json['pos_program']?.toString() ?? 'Umum',
      buktiFoto: json['bukti_foto']?.toString() ?? json['foto']?.toString(),
    );
  }

  double get unitPrice => (jumlah > 0 && estimasiNilai > 0) ? (estimasiNilai / jumlah) : 0.0;
}
