import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalIdCard(),
    );
  }
}

class DigitalIdCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3F8),
      appBar: AppBar(
        title: const Text("Digital ID Card"),
        centerTitle: true,
        backgroundColor: const Color(0xFF6B8793),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 24,
                horizontal: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [


                  CircleAvatar(
                    radius: 65,
                    backgroundImage: AssetImage("image/pic.jpeg"),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Joy",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Batch: 63, Department of CSE",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const Divider(height: 30),

                  infoRow(Icons.person, "ID: 0182410012101001"),

                  const SizedBox(height: 10),

                  infoRow(Icons.email, "Email: joy@gmail.com"),

                  const SizedBox(height: 10),

                  infoRow(Icons.phone, "Phone: +8801610627060"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700]),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}