import 'package:equatable/equatable.dart';
import 'dart:io';

class PenyakitParam extends Equatable {
  final String nama;
  final String namaIlmiah;
  final String penularan;
  final String deskripsi;
  final File? gambar;
  final String referensi;
  final int kategori;

  const PenyakitParam({
    required this.nama,
    required this.namaIlmiah,
    required this.penularan,
    required this.deskripsi,
    this.gambar,
    required this.referensi,
    required this.kategori,
  });

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'nama_ilmiah': namaIlmiah,
      'penularan': penularan,
      'deskripsi': deskripsi,
      'referensi': referensi,
      'kategori': kategori,
    };
  }

  @override
  List<Object?> get props => [
        nama,
        namaIlmiah,
        penularan,
        deskripsi,
        gambar,
        referensi,
        kategori,
      ];
}

class SearchParam extends Equatable {
  final String? nama;
  final int? kategori;

  const SearchParam({
    this.nama,
    this.kategori,
  });

  Map<String, dynamic> toQueryParams() {
    Map<String, dynamic> params = {};
    if (nama != null && nama!.isNotEmpty) {
      params['nama'] = nama;
    }
    if (kategori != null) {
      params['kategori'] = kategori;
    }
    return params;
  }

  @override
  List<Object?> get props => [nama, kategori];
}