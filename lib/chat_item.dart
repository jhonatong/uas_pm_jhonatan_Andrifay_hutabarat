import 'package:flutter/material.dart';
import 'login_page.dart';

class ChatItem extends StatelessWidget {
  final String nama;
  final String jam;
  final String foto;
  final String pesan; 

  const ChatItem({
    super.key, 
    required this.nama, 
    required this.jam, 
    required this.foto,
    required this.pesan, 
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailPage(nama: nama),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          // 1. Ganti warna ke Biru Muda sesuai contoh dosen
          color: const Color(0xFFE3F2FD), 
          // 2. Border Merah sesuai perintah
          border: Border.all(color: Colors.red, width: 2),
          // 3. Lengkungan unik: hanya tumpul di pojok kiri atas, kiri bawah, & kanan bawah
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              // Pastikan path image sesuai dengan folder assets kamu
              backgroundImage: AssetImage('assets/images/$foto'),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.done_all,
                        size: 18, 
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 5),
                      Expanded( 
                        child: Text(
                          pesan, 
                          style: const TextStyle(color: Colors.black54),
                          overflow: TextOverflow.ellipsis, 
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            // Tampilan jam/bulan di pojok kanan sesuai contoh
            Text(
              jam,
              style: const TextStyle(
                color: Colors.blue, 
                fontSize: 12, 
                fontStyle: FontStyle.italic
              ),
            ),
          ],
        ),
      ),
    );
  }
}