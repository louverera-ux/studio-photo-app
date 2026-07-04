import 'package:flutter/material.dart';

import '../../api/photo_api.dart';
import 'detail_package_page.dart';

class PhotoApiPage extends StatefulWidget {
  const PhotoApiPage({super.key});

  @override
  State<PhotoApiPage> createState() => _PhotoApiPageState();
}

class _PhotoApiPageState extends State<PhotoApiPage> {
  final PhotoApi api = PhotoApi();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Price List Studio Photo"),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: api.getPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];

              return Card(
                margin: const EdgeInsets.all(10),
                elevation: 4,
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPackagePage(
                          nama: item["nama"],
                          harga: item["harga"],
                          gambar: item["gambar"],
                        ),
                      ),
                    );
                  },
                  leading: item["nama"] == "Graduation Package"
                      ? const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.orange,
                          child: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item["gambar"],
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return const CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.orange,
                                child: Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),
                  title: Text(
                    item["nama"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(item["harga"]),
                  trailing: const Icon(Icons.arrow_forward_ios),
                ),
              );
            },
          );
        },
      ),
    );
  }
}