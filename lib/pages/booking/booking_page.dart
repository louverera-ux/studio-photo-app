import 'package:flutter/material.dart';
import '../../models/booking_model.dart';
import '../../services/booking_service.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final BookingService bookingService = BookingService();

  final TextEditingController namaController = TextEditingController();
  final TextEditingController layananController = TextEditingController();
  final TextEditingController tanggalController = TextEditingController();

  void tambahBooking() {
    namaController.clear();
    layananController.clear();
    tanggalController.clear();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Tambah Booking"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(
                    labelText: "Nama",
                  ),
                ),
                TextField(
                  controller: layananController,
                  decoration: const InputDecoration(
                    labelText: "Layanan",
                  ),
                ),
                TextField(
                  controller: tanggalController,
                  decoration: const InputDecoration(
                    labelText: "Tanggal",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                BookingModel booking = BookingModel(
                  nama: namaController.text,
                  layanan: layananController.text,
                  tanggal: tanggalController.text,
                );

                await bookingService.tambahBooking(booking);

                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  void editBooking(BookingModel booking) {
    namaController.text = booking.nama;
    layananController.text = booking.layanan;
    tanggalController.text = booking.tanggal;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Edit Booking"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(
                    labelText: "Nama",
                  ),
                ),
                TextField(
                  controller: layananController,
                  decoration: const InputDecoration(
                    labelText: "Layanan",
                  ),
                ),
                TextField(
                  controller: tanggalController,
                  decoration: const InputDecoration(
                    labelText: "Tanggal",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                BookingModel update = BookingModel(
                  id: booking.id,
                  nama: namaController.text,
                  layanan: layananController.text,
                  tanggal: tanggalController.text,
                );

                await bookingService.updateBooking(update);

                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  void hapusBooking(String id) async {
    await bookingService.hapusBooking(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Studio"),
        backgroundColor: Colors.orange,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: tambahBooking,
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<BookingModel>>(
        stream: bookingService.getBooking(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final bookingList = snapshot.data!;

          if (bookingList.isEmpty) {
            return const Center(
              child: Text("Belum ada booking"),
            );
          }

          return ListView.builder(
            itemCount: bookingList.length,
            itemBuilder: (context, index) {
              BookingModel booking = bookingList[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(booking.nama),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Layanan : ${booking.layanan}"),
                      Text("Tanggal : ${booking.tanggal}"),
                    ],
                  ),
                  trailing: SizedBox(
                    width: 90,
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),
                          onPressed: () {
                            editBooking(booking);
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            hapusBooking(booking.id!);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}