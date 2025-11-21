import 'package:flutter/material.dart';
import 'package:wisata/models/wisata.dart';
import 'package:wisata/screen/halaman_detail.dart';

class TampilanList extends StatelessWidget {
  const TampilanList({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: wisata.data.length,
      itemBuilder: (context, index) {
        var item = wisata.data[index];

        return Card(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.only(bottom: 15),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => halaman_detail(
                    nama: item['nama']!,
                    gambar: item['gambar']!,
                    deskripsi: item['deskripsi']!,
                    tag: item['nama']!, // Hero tag
                  ),
                ),
              );
            },
            child: Row(
              children: [
                Hero(
                  tag: item['nama']!,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                    child: Image.asset(
                      item['gambar']!,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    item['nama']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
