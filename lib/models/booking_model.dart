class BookingModel {
  String? id;
  String nama;
  String layanan;
  String tanggal;

  BookingModel({
    this.id,
    required this.nama,
    required this.layanan,
    required this.tanggal,
  });

  Map<String, dynamic> toMap() {
    return {
      "nama": nama,
      "layanan": layanan,
      "tanggal": tanggal,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map, String documentId) {
    return BookingModel(
      id: documentId,
      nama: map["nama"] ?? "",
      layanan: map["layanan"] ?? "",
      tanggal: map["tanggal"] ?? "",
    );
  }
}