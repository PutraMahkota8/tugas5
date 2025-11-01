import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String gambar;
  final String deskripsi;

  const DetailPage({
    super.key, 
    required this.judul,
    required this.gambar,
    required this.deskripsi
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 225, 224, 225),
      appBar: AppBar(
        title: Text(judul, style: GoogleFonts.aladin(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 9, 1, 10),
        foregroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Image.asset(gambar, height: 250),
            SizedBox(height: 20),
            Text(
              judul,
              style: GoogleFonts.afacad(fontSize: 24, fontWeight: FontWeight.bold, color: const Color.fromARGB(223, 92, 1, 22)),
            ),
            SizedBox(height: 10),
            Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
