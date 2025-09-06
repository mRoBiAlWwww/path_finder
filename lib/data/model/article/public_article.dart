import 'package:path_finder/domain/entities/article/article.dart';

class CatatanModel extends Article {
  const CatatanModel({
    required String judul,
    required String namaOrang,
    required String tanggal,
    required String jam,
    required String isi,
    required String gambar,
  }) : super(
         judul: judul,
         namaOrang: namaOrang,
         tanggal: tanggal,
         jam: jam,
         isi: isi,
         gambar: gambar,
       );

  factory CatatanModel.fromJson(Map<String, dynamic> json) {
    return CatatanModel(
      judul: json['judul'] as String,
      namaOrang: json['nama_orang'] as String,
      tanggal: json['tanggal'] as String,
      jam: json['jam'] as String,
      isi: json['isi'] as String,
      gambar: json['gambar'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'judul': judul,
      'nama_orang': namaOrang,
      'tanggal': tanggal,
      'jam': jam,
      'isi': isi,
      'gambar': gambar,
    };
  }
}
