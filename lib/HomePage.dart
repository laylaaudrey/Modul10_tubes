import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

            // ------------------- Header -------------------
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: const TextSpan(
                      text: "Selamat Siang, ",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                      children: [
                        TextSpan(
                          text: "Layla",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 45, 65, 194),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black54),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.location_pin, size: 18),
                        SizedBox(width: 5),
                        Text("Palu"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            // ------------------- Weather Card -------------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xff85d7ff),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Icon(Icons.wb_sunny, color: Colors.yellow, size: 60),
                      Text(
                        "30°",
                        style: TextStyle(fontSize: 48, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Cerah Berawan",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const Text(
                    "Jum'at 10 November",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 15),
                  const Divider(color: Colors.white),
                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      WeatherInfo(
                        title: "Kec. Angin",
                        value: "9 Km/jam",
                        icon: Icons.air,
                      ),
                      WeatherInfo(
                        title: "Kelembapan",
                        value: "20%",
                        icon: Icons.water_drop,
                      ),
                      WeatherInfo(
                        title: "Peluang Hujan",
                        value: "40%",
                        icon: Icons.cloud,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ------------------- Berita Bencana -------------------
            const Text(
              "Berita Bencana",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text(
              "Lihat berita terkini yang ada di seluruh Indonesia",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // ------------------- News Card -------------------
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_pin, color: Colors.blue),
                      SizedBox(width: 5),
                      Text("Palu"),
                      Spacer(),
                      Text(
                        "12 Mei 2025 12:34",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                          image: const DecorationImage(
                            image: AssetImage(
                              "assets/images/gempa.jpg",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "Gempa Bumi\nHari ini pada 10 Juni 2025 terjadi gempa di daerah…",
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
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

// ------------------- Weather Info Widget -------------------
class WeatherInfo extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const WeatherInfo({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.white),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(color: Colors.white)),
        Text(value, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}
