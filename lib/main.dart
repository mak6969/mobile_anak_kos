import 'package:flutter/material.dart';

// Fungsi utama yang akan dijalankan saat aplikasi dimulai
void main() {
  runApp(const MyApp());
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const IAmAnakKosanPage(),
    );
  }
}

// Halaman utama
class IAmAnakKosanPage extends StatelessWidget {
  const IAmAnakKosanPage({super.key});  // ← nama class dan constructor harus sama

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "I Am Anak Kosan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.blue.shade700,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Selamat datang di kosan! 🏠'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2), // biru lebih gelap
              Color(0xFFE3F2FD), // biru sangat muda
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "I Am Anak Kosan",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 4,
                        color: Colors.black26,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 5,
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.ramen_dining,
                              size: 80,
                              color: Colors.orange,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "🍜 King of Instant Food 🍜",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.blue.shade200,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.auto_awesome,
                                  color: Colors.amber,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Fakta Anak Kosan",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),

                            _buildFactItem(
                              icon: Icons.school,
                              iconColor: Colors.purple,
                              text: "📚 Belajar mendadak 5 menit sebelum ujian",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.restaurant,
                              iconColor: Colors.orange,
                              text: "🍜 Makan Indomie 3x sehari, 7 hari seminggu",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.bedtime,
                              iconColor: Colors.indigo,
                              text: "😴 Tidur kurang dari 5 jam = normal",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.wallet,
                              iconColor: Colors.red,
                              text: "💰 Dompet kosong di tanggal 10? Tentu saja!",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.cleaning_services,
                              iconColor: Colors.teal,
                              text: "🧹 Kosan berdebu? Nanti aja, masih ada tugas!",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.movie,
                              iconColor: Colors.pink,
                              text: "🎬 Nonton drakor sampai subuh, lalu tidur di kelas",
                            ),
                            const SizedBox(height: 12),
                            _buildFactItem(
                              icon: Icons.call,
                              iconColor: Colors.green,
                              text: "📞 'Ma, uangnya mau masuk!' (Setiap bulan)",
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Semangat Anak Kosan! 💪"),
                                content: const Text(
                                  "Kamu tidak sendirian! Semua anak kosan pernah merasakan hal yang sama. "
                                      "Tetap semangat dan jangan lupa makan yang teratur! 🍽️",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("OK, Kak!"),
                                  ),
                                ],
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Saya Anak Kosan!",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                Text(
                  "Made with ❤️ for all Anak Kosan",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFactItem({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 24,
          color: iconColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}