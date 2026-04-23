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
      title: 'Digital ID Card',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const DigitalIdCard(),
    );
  }
}

class DigitalIdCard extends StatelessWidget {
  const DigitalIdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1F9),
      appBar: AppBar(
        title: const Text(
          'Digital ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Avatar (Safe Icon)
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),

                const SizedBox(height: 20),

                // Name
                const Text(
                  'Nondini Bhattacharjee',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                // Batch & Department
                const Text(
                  'Batch: 63rd, Department of CSE',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 20),
                const Divider(thickness: 1.2),
                const SizedBox(height: 10),

                // ID
                const ListTile(
                  leading: Icon(Icons.perm_identity, color: Colors.indigo),
                  title: Text(
                    'ID: 0182410012101003',
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                // Email
                const ListTile(
                  leading: Icon(Icons.email, color: Colors.indigo),
                  title: Text(
                    'Email: nondinibhattacharjee@gmail.com',
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                // Phone
                const ListTile(
                  leading: Icon(Icons.phone, color: Colors.indigo),
                  title: Text(
                    'Phone: +8801567896540',
                    style: TextStyle(fontSize: 18),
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
