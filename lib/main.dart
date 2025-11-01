import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tugaslimaaaa/detail_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Buku',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> books = [
      {
        'judul': 'Bendera Setengah Tiang',
        'gambar': 'assets/bst.jpg',
        'deskripsi': 'Novel ini menceritakan perjuangan "GEMARAN", kelompok aktivis mahasiswa Universitas Veteran, dalam mengungkap "kasus pelecehan dan pelanggaran HAM" oleh pejabat kampus. Setelah gedung UKM runtuh dan menewaskan mahasiswa, mereka menggelar "aksi unjuk rasa" menuntut keadilan.'
      },
      {
        'judul': 'Housemate',
        'gambar': 'assets/housemate.jpg',
        'deskripsi': 'Sabiru adalah salah satu dari enam mahasiswa yang tinggal di kos bersama. Suatu hari, ia menemukan gerbang kos terbuka dan menemukan bahwa teman-temannya sudah kembali, tetapi dalam bentuk yang tidak pernah ia bayangkan sebelumnya, yang mengindikasikan bahwa ada kejadian supranatural atau misterius yang telah terjadi di kos tersebut. '
      },
      {
        'judul': 'Romansa Kota Bandung',
        'gambar': 'assets/rkb.jpg',
        'deskripsi': 'Ini romansa di kota Bandung yang terjadi di hidupnya Kamila. Tentang dia, Bandung dan seisinya. Pertemuannya dengan laki-laki yang memakai seragam dengan bet nama ditulis terbalik adalah episode yang ia harap terjadi berulang kali. '
      },
      {
        'judul': 'Seporsi Mie Ayam Sebelum Mati',
        'gambar': 'assets/seporsi.jpg',
        'deskripsi': 'Saat 24 jam itu tiba, Ale telah bersiap dengan kemeja hitam dan celana hitam, bak baju melayat ke pemakamannya sendiri. Ia kenakan topi kecurut ulang tahun dan meletuskan konfeti yang ia beli untuk dirinya sendiri.'
      },
    ];

    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 225, 224, 225),
      appBar: AppBar(title: Text('Daftar Buku',style: GoogleFonts.aladin(color: Colors.white),), backgroundColor: const Color.fromARGB(255, 9, 1, 10), centerTitle: true),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return ListTile(
            title: Text(book['judul']!, style: GoogleFonts.afacad(fontSize: 15, color: Colors.black)),
            trailing: Icon(Icons.arrow_right, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context)=> DetailPage( 
                    judul: book['judul']!,
                    gambar: book['gambar']!,
                    deskripsi: book['deskripsi']!,
                  ),
                )
              );
            },
          );
        },
      ),
    );
  }
}
