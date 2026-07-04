import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/booking_model.dart';

class BookingService {
  final CollectionReference bookingCollection =
      FirebaseFirestore.instance.collection("booking");

  Future<void> tambahBooking(BookingModel booking) async {
    await bookingCollection.add(booking.toMap());
  }

  Future<void> updateBooking(BookingModel booking) async {
    await bookingCollection.doc(booking.id).update(booking.toMap());
  }

  Future<void> hapusBooking(String id) async {
    await bookingCollection.doc(id).delete();
  }

  Stream<List<BookingModel>> getBooking() {
    return bookingCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BookingModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }
}