import 'package:flutter/material.dart';

void main() {
  runApp(const PetAdoptionApp());
}

class PetAdoptionApp extends StatelessWidget {
  const PetAdoptionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adopsi Hewan',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

// ====================================================================
// MODEL DATA & DUMMY DATA
// ====================================================================

// Data untuk Kategori Hewan
class Category {
  final String name;
  final IconData icon;
  final Color color;

  Category(this.name, this.icon, this.color);
}

// Data untuk Hewan
class Pet {
  final String name;
  final String breed;
  final String imageUrl;
  final String category;

  Pet({required this.name, required this.breed, required this.imageUrl, required this.category});
}

// List Hewan yang tersedia
final List<Pet> petList = [
  // Kucing
  Pet(name: 'Mochi', breed: 'Mix-Persian', imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=500&q=60', category: 'Kucing'),
  Pet(name: 'Oyen', breed: 'Kucing Kampung', imageUrl: 'https://images.unsplash.com/photo-1573865526739-10659fec78a5?auto=format&fit=crop&w=500&q=60', category: 'Kucing'),
  // Anjing
  Pet(name: 'Heli', breed: 'Golden Retriever', imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=500&q=60', category: 'Anjing'),
  Pet(name: 'Bobi', breed: 'Pomeranian', imageUrl: 'https://images.unsplash.com/photo-1600804340584-c7db2eacf0bf?auto=format&fit=crop&w=500&q=60', category: 'Anjing'),
  // Burung
  Pet(name: 'Rio', breed: 'Macaw', imageUrl: 'https://images.unsplash.com/photo-1552728089-57bdde30beb3?auto=format&fit=crop&w=500&q=60', category: 'Burung'),
  // Ikan
  Pet(name: 'Nemo', breed: 'Clownfish', imageUrl: 'https://images.unsplash.com/photo-1524704654690-b56c05c78a00?auto=format&fit=crop&w=500&q=60', category: 'Ikan'),
];

// ====================================================================
// 1. HALAMAN UTAMA (KATEGORI)
// ====================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi 4 kategori
    final List<Category> categories = [
      Category('Kucing', Icons.pets, Colors.orange),
      Category('Anjing', Icons.pets_outlined, Colors.brown),
      Category('Burung', Icons.flutter_dash, Colors.blue),
      Category('Ikan', Icons.water_drop, Colors.cyan),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Adopsi Sahabatmu', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar Header
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  'https://images.unsplash.com/photo-1450778869180-41d0601e046e?auto=format&fit=crop&w=800&q=80',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 30),
              
              const Text(
                'Pilih Kategori',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Grid 4 Ikon Kategori
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.2, // Bentuk kotak sedikit persegi panjang
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return GestureDetector(
                    onTap: () {
                      // Pindah ke halaman daftar hewan sesuai kategori
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PetListScreen(categoryName: cat.name),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade200, blurRadius: 5, spreadRadius: 2)
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cat.icon, size: 50, color: cat.color),
                          const SizedBox(height: 10),
                          Text(cat.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ====================================================================
// 2. HALAMAN DAFTAR HEWAN (BERDASARKAN KATEGORI)
// ====================================================================

class PetListScreen extends StatelessWidget {
  final String categoryName;

  const PetListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Menyaring list hewan agar yang tampil hanya kategori yang dipilih
    final filteredPets = petList.where((pet) => pet.category == categoryName).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Adopsi $categoryName', style: const TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: filteredPets.isEmpty
          ? const Center(child: Text('Belum ada hewan di kategori ini.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredPets.length,
              itemBuilder: (context, index) {
                final pet = filteredPets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        // Foto Hewan
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            pet.imageUrl,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Info & Tombol
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(pet.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              Text(pet.breed, style: TextStyle(color: Colors.grey[600])),
                              const SizedBox(height: 15),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  ),
                                  onPressed: () {
                                    // Panggil popup konfirmasi
                                    _showAdoptionDialog(context, pet);
                                  },
                                  child: const Text('Adopsi', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  // ====================================================================
  // 3. POP-UP FLOATING KONFIRMASI ADOPSI
  // ====================================================================
  void _showAdoptionDialog(BuildContext context, Pet pet) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Konfirmasi Adopsi'),
          content: Text('Apakah kamu yakin ingin mengadopsi ${pet.name} si ${pet.breed}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // Tombol batal, tutup pop-up
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                Navigator.pop(context); // Tutup pop-up
                // Tampilkan pesan sukses di bagian bawah
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Terima kasih telah mengadopsi ${pet.name}!')),
                );
              },
              child: const Text('Ya, Adopsi', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}