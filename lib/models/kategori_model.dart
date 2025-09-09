import 'package:equatable/equatable.dart';

class KategoriModel extends Equatable {
  final int id;
  final String nama;

  const KategoriModel({
    required this.id,
    required this.nama,
  });

  factory KategoriModel.fromJson(Map<String, dynamic> json) {
    return KategoriModel(
      id: json['id'] as int,
      nama: json['nama'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
    };
  }

  @override
  List<Object?> get props => [id, nama];
}