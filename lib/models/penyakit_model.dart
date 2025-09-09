import 'package:equatable/equatable.dart';

class PenyakitModel extends Equatable {
  final int id;
  final String nama;
  final String namaIlmiah;
  final String penularan;
  final String deskripsi;
  final String? gambar;
  final String referensi;
  final int kategori;

  const PenyakitModel({
    required this.id,
    required this.nama,
    required this.namaIlmiah,
    required this.penularan,
    required this.deskripsi,
    this.gambar,
    required this.referensi,
    required this.kategori,
  });

  factory PenyakitModel.fromJson(Map<String, dynamic> json) {
    return PenyakitModel(
      id: json['id'] as int,
      nama: json['nama'] as String,
      namaIlmiah: json['nama_ilmiah'] as String,
      penularan: json['penularan'] as String,
      deskripsi: json['deskripsi'] as String,
      gambar: json['gambar'] as String?,
      referensi: json['referensi'] as String,
      kategori: json['kategori'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'nama_ilmiah': namaIlmiah,
      'penularan': penularan,
      'deskripsi': deskripsi,
      'gambar': gambar,
      'referensi': referensi,
      'kategori': kategori,
    };
  }

  @override
  List<Object?> get props => [
        id,
        nama,
        namaIlmiah,
        penularan,
        deskripsi,
        gambar,
        referensi,
        kategori,
      ];
}