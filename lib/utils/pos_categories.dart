String getNeracaItemOptionValue(Map<String, dynamic> item) {
  final rawCode = item['code']?.toString().trim() ?? '';
  if (rawCode.isNotEmpty && rawCode != '-') {
    return rawCode;
  }
  return item['name']?.toString().trim() ?? '';
}

bool isDonasiBarangItem(dynamic itemOrCode) {
  final raw = itemOrCode is Map
      ? '${itemOrCode['code'] ?? ''} ${itemOrCode['name'] ?? ''} ${itemOrCode['is_donasi_barang'] == true ? 'donasi_barang' : ''}'
      : itemOrCode?.toString() ?? '';
  final lower = raw.toLowerCase();
  return lower.contains('d.barang') ||
      lower.contains('d.brg') ||
      lower.contains('a.brg') ||
      lower == 'd.b' ||
      lower == 'd.b1' ||
      lower.startsWith('d.b ') ||
      lower.startsWith('d.b1 ') ||
      lower.contains('donasi_barang') ||
      lower.contains('donasi barang') ||
      lower.contains('donatur barang') ||
      lower.contains('natura');
}

bool isMaterialExpenseItem(String val, [String? label]) {
  final combined = '$val ${label ?? ''}'.toLowerCase();
  return val.toLowerCase() == 'belanja_material' ||
      val.toUpperCase() == 'M' ||
      combined.contains('material') ||
      combined.contains('barang') ||
      combined.contains('logistik');
}
