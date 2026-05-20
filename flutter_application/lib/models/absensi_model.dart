class AbsensiModel {
  final int id;
  final String tanggal;
  final String status;
  final String? keterangan;
  final String namaSantri;

  AbsensiModel(
      {required this.id,
      required this.tanggal,
      required this.status,
      this.keterangan,
      required this.namaSantri});

  factory AbsensiModel.fromJson(Map<String, dynamic> json) {
    return AbsensiModel(
      id: json['id'],
      tanggal: json['tanggal'],
      status: json['status'],
      keterangan: json['keterangan'],
      namaSantri: json['user']['name'],
    );
  }
}
