class Sepatu {
  String id;
  String nama;
  int harga;
  int stok;
  String foto;

  Sepatu({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory Sepatu.fromJson(Map<String, dynamic> json) => Sepatu(
    id: json['kd_sepatu'] ?? '',
    nama: json['nama'] ?? '',
    harga: int.tryParse(json['harga'].toString()) ?? 0,
    stok: int.tryParse(json['stok'].toString()) ?? 0,
    foto: json['foto'] ?? '',
  );

  Map<String, String> toForm() => {
    'kd_sepatu': id,
    'nama': nama,
    'harga': harga.toString(),
    'stok': stok.toString(),
    'foto': foto,
  };
}
