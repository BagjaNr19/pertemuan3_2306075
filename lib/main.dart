import 'package:flutter/material.dart';

void main() {
  runApp(const MainPage());
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor:
            Colors.grey[50], // Background yang lebih lembut
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // Opsional, bisa pakai GoogleFonts
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'Pertemuan 3',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.black87,
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Profil
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(
                        'https://tse4.mm.bing.net/th/id/OIP.vf4CqK71eS_0v9SlBuFmDgHaEJ?pid=Api&P=0&h=180', // Ukuran gambar diperbesar agar tidak pecah
                      ),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Welcome,",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          "Beje",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 2. Banner Promosi
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage('https://picsum.photos/600/300'),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    // Gradien agar teks lebih mudah dibaca
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.bottomLeft,
                  child: const Text(
                    'Flash Sale\nUp To 50% Off',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ),

              // 3. Kategori (Bisa di-scroll ke samping)
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  children: [
                    _buildCategoryChip('Garfit', true),
                    _buildCategoryChip('Sampoerna Mild', false),
                    _buildCategoryChip('Marlboro', false),
                    _buildCategoryChip('Djarum Super', false),
                    _buildCategoryChip('Djie Sams', false),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 4. Judul Produk
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Rekomendasi Untukmu',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // 5. Grid Produk
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(), // Scroll diatur oleh SingleChildScrollView utama
                  childAspectRatio:
                      0.75, // Menyesuaikan rasio agar gambar dan teks muat
                  children: [
                    _buildProductCard(
                      'Garam Filter',
                      'Rp 27.000',
                      'https://tse3.mm.bing.net/th/id/OIP.u5lUFHMIUWSwbd3ccI_aswHaGY?pid=Api&P=0&h=180',
                    ),
                    _buildProductCard(
                      'Sampoerna Mild',
                      'Rp 38.000',
                      'https://tse4.mm.bing.net/th/id/OIP.r0wNaCtP5YsFOBdag1aCVgHaHa?pid=Api&P=0&h=180',
                    ),
                    _buildProductCard(
                      'Marlboro Merah',
                      'Rp 50.000',
                      'https://tse2.mm.bing.net/th/id/OIP.GtAGzq2wsapeUWAYfjh5YwHaHa?pid=Api&P=0&h=180',
                    ),
                    _buildProductCard(
                      'Jarum Super',
                      'Rp 27.000',
                      'https://tse1.mm.bing.net/th/id/OIP.CInnPbI9I6bmDsLJV1m6hQHaHa?pid=Api&P=0&h=180',
                    ),
                    _buildProductCard(
                      'Djie Sams',
                      'Rp 999.999',
                      'https://tse3.mm.bing.net/th/id/OIP.uf0JEFtnWBYCuNien2r-rgHaHa?pid=Api&P=0&h=180',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper untuk Kategori
  Widget _buildCategoryChip(String title, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Colors.blueAccent : Colors.white,
          foregroundColor: isSelected ? Colors.white : Colors.black87,
          elevation: isSelected ? 2 : 0,
          side: isSelected
              ? BorderSide.none
              : BorderSide(color: Colors.grey[300]!),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {},
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }

  // Widget Helper untuk Kartu Produk
  Widget _buildProductCard(String title, String price, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(
                    color: Colors
                        .blueAccent, // Warna harga dibuat senada dengan tema
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
