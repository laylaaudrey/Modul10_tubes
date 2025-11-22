import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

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
              child: Icon(Icons.person, size: 25),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),

            // ---------------- Header + Setting Icon ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Profil",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.settings, size: 30),
              ],
            ),

            const SizedBox(height: 25),

            Center(
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Color(0xffc7ecff),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("assets/profile.jpg"),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Nama Pengguna",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text("nama@email.com", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                children: [
                  ProfileMenuItem(icon: Icons.person, title: "Edit Profil"),
                  const Divider(),
                  ProfileMenuItem(icon: Icons.lock, title: "Ubah Password"),
                  const Divider(),
                  ProfileMenuItem(icon: Icons.info, title: "Tentang Aplikasi"),
                  const Divider(),
                  ProfileMenuItem(
                    icon: Icons.logout,
                    title: "Logout",
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? color;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, size: 28, color: color ?? Colors.black),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 16, color: color ?? Colors.black),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18),
        ],
      ),
    );
  }
}
