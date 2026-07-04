import 'package:flutter/material.dart';

import '../booking/booking_page.dart';
import '../profile/profile_page.dart';
import 'photo_api_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeTab(),
    BookingPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Studio Photo"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.orange,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Booking",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [

        const Card(
          child: ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: Colors.orange,
            ),
            title: Text("Wedding Photo"),
            subtitle: Text("Paket Foto Wedding"),
          ),
        ),

        const SizedBox(height: 10),

        const Card(
          child: ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: Colors.orange,
            ),
            title: Text("Graduation Photo"),
            subtitle: Text("Paket Foto Wisuda"),
          ),
        ),

        const SizedBox(height: 10),

        const Card(
          child: ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: Colors.orange,
            ),
            title: Text("Family Photo"),
            subtitle: Text("Paket Foto Keluarga"),
          ),
        ),

        const SizedBox(height: 10),

        const Card(
          child: ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: Colors.orange,
            ),
            title: Text("Birthday Photo"),
            subtitle: Text("Paket Foto Birthday"),
          ),
        ),

        const SizedBox(height: 30),

        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.cloud_download),
          label: const Text(
            "Lihat Data REST API",
            style: TextStyle(fontSize: 16),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PhotoApiPage(),
              ),
            );
          },
        ),
      ],
    );
  }
}