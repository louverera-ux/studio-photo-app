import 'package:flutter/material.dart';

import '../booking/booking_page.dart';

class DetailPackagePage extends StatelessWidget {
  final String nama;
  final String harga;
  final String gambar;

  const DetailPackagePage({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nama),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Image.network(
              gambar,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  height: 250,
                  color: Colors.orange.shade100,
                  child: const Center(
                    child: Icon(
                      Icons.camera_alt,
                      size: 80,
                      color: Colors.orange,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Text(
              nama,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              harga,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Fasilitas",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.orange),
              title: Text("Unlimited Photo"),
            ),

            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.orange),
              title: Text("Free Editing"),
            ),

            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.orange),
              title: Text("Softcopy HD"),
            ),

            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.orange),
              title: Text("Album Premium"),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.calendar_month),
                label: const Text("Booking Sekarang"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BookingPage(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}