import 'package:flutter/material.dart';
import 'package:api_app/models/post.dart';
import 'package:api_app/services/remote_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
} // <-- Tadi kurang kurung kurawal penutup di sini

class _HomePageState extends State<HomePage> {
  List<Post>? posts;
  bool isLoaded = false; // Mengubah 'var' menjadi 'bool' agar tipe datanya jelas

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    posts = await RemoteService().getPosts();
    if (posts != null) {
      setState(() {
        isLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter API Example"),
        centerTitle: true,
      ),
      body: Visibility(
        visible: isLoaded,
        replacement: const Center(
          child: CircularProgressIndicator(),
        ),
        child: ListView.builder(
          // Menggunakan ?? 0 untuk menghindari crash jika posts ternyata null
          itemCount: posts?.length ?? 0, 
          itemBuilder: (context, index) {
            // Mengambil satu item post agar kode di bawah lebih bersih
            final post = posts![index]; 
            
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      post.body ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}