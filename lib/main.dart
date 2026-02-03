import 'package:flutter/material.dart';
import 'chat_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MyPage(),
    );
  }
}


class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> chatData = [
      {"nama": "Jhonatan Hutabarat", "jam": "08:00", "foto": "foto1.jpg", "pesan": "otw pulang"},
      {"nama": "Krisna Zendrato", "jam": "09:15", "foto": "foto2.jpg", "pesan": "Ayo mabar"},
      {"nama": "Fikry", "jam": "10:30", "foto": "foto3.jpg", "pesan": "p"},
      {"nama": "Yose", "jam": "11:45", "foto": "foto4.jpg", "pesan": "Yok mancing"},
      {"nama": "Heri", "jam": "13:20", "foto": "foto5.jpg", "pesan": "kemana kita?"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Aplikasi Chat")),
      body: ListView.builder(
        itemCount: chatData.length,
        itemBuilder: (context, index) {
          return ChatItem(
            nama: chatData[index]["nama"]!,
            jam: chatData[index]["jam"]!,
            foto: chatData[index]["foto"]!,
            pesan: chatData[index]["pesan"]!, 
          );
        },
      ),
    );
  }
}