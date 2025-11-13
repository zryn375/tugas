import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {

  final String nama;
  final String email;
  final String umur;
  final String jurusan;

  const ResultPage({
    Key? key,
    required this.nama,
    required this.email,
    required this.umur,
    required this.jurusan,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hasil Input'), // [cite: 31]
      ),
      body: Padding( // [cite: 19]
        padding: const EdgeInsets.all(16.0),
        child: Card( // [cite: 19]
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column( // [cite: 19]
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // Membuat Card se-fit konten
              children: [
                Text(
                  'Data Pengguna:',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                Text('Nama: $nama'), // Menampilkan data hasil input [cite: 28]
                Text('Email: $email'),
                Text('Umur: $umur tahun'),
                Text('Jurusan: $jurusan'),
                SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    child: Text('Kembali'), // [cite: 33]
                    onPressed: () {
                      // Navigasi POP: Kembali ke halaman sebelumnya (FormPage)
                      Navigator.pop(context); // [cite: 11]
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}