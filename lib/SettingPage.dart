import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------ Bottom Navigation ------------------
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        color: const Color(0xffc7ecff),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Icon(Icons.home, size: 30),
            Icon(Icons.article, size: 30),
            Icon(Icons.location_on, size: 30),
            Icon(Icons.notifications, size: 30),
            CircleAvatar(
              radius: 17,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 26),
            ),
          ],
        ),
      ),

      // ------------------ Body ------------------
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),

            const Text(
              "Pengaturan",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // ------------------ Settings List ------------------
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                children: [
                  SettingItem(
                    icon: Icons.language,
                    title: "Bahasa",
                    subtitle: "Indonesia",
                  ),
                  const Divider(),
                  SettingItem(
                    icon: Icons.color_lens,
                    title: "Tema Aplikasi",
                    subtitle: "Terang",
                  ),
                  const Divider(),
                  SettingItem(
                    icon: Icons.notifications_active,
                    title: "Notifikasi",
                    subtitle: "Aktif",
                  ),
                  const Divider(),
                  SettingItem(
                    icon: Icons.lock,
                    title: "Privasi & Keamanan",
                    subtitle: "Atur akses akun",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ------------------ Logout Button ------------------
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                child: const Text("Logout", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------ Setting Item Widget ------------------
class SettingItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const SettingItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ),
        const Icon(Icons.arrow_forward_ios, size: 18),
      ],
    );
  }
}
