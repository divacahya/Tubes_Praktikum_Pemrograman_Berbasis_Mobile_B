import 'package:flutter/material.dart';
import '../dokter/dokter_penyakit_dalam_screen.dart';
import '../dokter/dokter_anak_screen.dart';
import '../dokter/dokter_gigi_screen.dart';
import '../dokter/dokter_jantung_screen.dart';
import '../dokter/dokter_tht_screen.dart';
import '../dokter/dokter_kandungan_screen.dart';
import '../dokter/dokter_kulit_screen.dart';
import '../dokter/dokter_mata_screen.dart';
import '../dokter/dokter_bedah_screen.dart';
import '../dokter/dokter_poli_screen.dart';
import '../dokter/dokter_saraf_screen.dart';
import '../dokter/dokter_paru_screen.dart';


class SpesialisScreen extends StatefulWidget {
  const SpesialisScreen({super.key});

  @override
  State<SpesialisScreen> createState() =>
      _SpesialisScreenState();
}

class _SpesialisScreenState
    extends State<SpesialisScreen> {
void bukaSpesialis(String title) {
  switch (title) {

    case "Penyakit Dalam":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterPenyakitDalamScreen(),
        ),
      );
    case "Anak":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterAnakScreen(),
        ),
      );
    case "Gigi":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterGigiScreen(),
        ),
      );
    case "Jantung":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterJantungScreen(),
        ),
      );
    case "Tht":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterTHTScreen(),
        ),
      );
    case "Kulit":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterKulitScreen(),
        ),
      );
    case "Mata":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterMataScreen(),
        ),
      );
    case "Bedah":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterBedahScreen(),
        ),
      );
    case "Poli":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterPoliScreen(),
        ),
      );
    case "Saraf":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterSarafScreen(),
        ),
      );
    case "Paru":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterParuScreen(),
        ),
      );

      break;

  }
}
  String searchText = "";

  final List<Map<String, dynamic>> spesialisList = [
    {
      "icon": Icons.coronavirus,
      "title": "Penyakit Dalam",
      "subtitle":
          "Dokter spesialis penyakit dalam",
    },
    {
      "icon": Icons.child_care,
      "title": "Anak",
      "subtitle":
          "Dokter spesialis anak",
    },
    {
      "icon": Icons.medical_services,
      "title": "Gigi",
      "subtitle":
          "Dokter spesialis gigi",
    },
    {
      "icon": Icons.favorite_outline,
      "title": "Jantung",
      "subtitle":
          "Dokter spesialis jantung",
    },
    {
      "icon": Icons.hearing,
      "title": "THT",
      "subtitle":
          "Dokter spesialis THT",
    },
    {
      "icon": Icons.pregnant_woman,
      "title": "Kandungan & Kebidanan",
      "subtitle":
          "Dokter spesialis kandungan",
    },
    {
      "icon": Icons.health_and_safety,
      "title": "Kulit & Kelamin",
      "subtitle":
          "Dokter spesialis kulit",
    },
    {
      "icon": Icons.remove_red_eye,
      "title": "Mata",
      "subtitle":
          "Dokter spesialis mata",
    },
    {
      "icon": Icons.medication,
      "title": "Bedah",
      "subtitle":
          "Dokter spesialis bedah",
    },
    {
      "icon": Icons.local_hospital,
      "title": "Poli Umum",
      "subtitle":
          "Dokter spesialis poli umum",
    },
    {
      "icon": Icons.psychology,
      "title": "Saraf",
      "subtitle":
          "Dokter spesialis saraf",
    },
    {
      "icon": Icons.air,
      "title": "Paru",
      "subtitle":
          "Dokter spesialis paru",
    },
    {
      "icon": Icons.water_drop,
      "title": "Ginjal",
      "subtitle":
          "Dokter spesialis ginjal",
    },
    {
      "icon": Icons.psychology_alt,
      "title": "Psikologi",
      "subtitle":
          "Dokter spesialis psikologi",
    },
    {
      "icon": Icons.child_friendly,
      "title": "Tumbuh Kembang",
      "subtitle":
          "Dokter spesialis anak",
    },
    {
      "icon": Icons.monitor_heart,
      "title": "Rehabilitasi Medis",
      "subtitle":
          "Dokter rehabilitasi medis",
    },
  ];

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [

            /// HEADER
            Row(
              children: [

                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios,
                  ),
                ),

                const Expanded(
                  child: Center(
                    child: Text(
                      "Spesialis Dokter",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Image.asset(
                  "assets/images/logo.png",
                  height: 40,
                  errorBuilder: (_, __, ___) =>
                      const Icon(
                    Icons.local_hospital,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SEARCH
            Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  hintText: "Cari spesialis",
                ),
              ),
            ),

const SizedBox(height: 25),

...spesialisList.where((item) {
  return item["title"]
      .toString()
      .toLowerCase()
      .contains(searchText.trim().toLowerCase());
}).map((item) {
return GestureDetector(
  onTap: () {
    bukaSpesialis(
      item["title"] as String,
    );
  },
  child: spesialisItem(
    item["icon"] as IconData,
    item["title"] as String,
    item["subtitle"] as String,
  ),
);
}).toList(),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        height: 85,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFE0E0E0),
            ),
          ),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,

          children: [

            InkWell(
              onTap: () {
                Navigator.popUntil(
                  context,
                  (route) => route.isFirst,
                );
              },
              child: const NavItem(
                icon: Icons.home,
                title: "Home",
              ),
            ),

            const NavItem(
              icon: Icons.receipt_long,
              title: "Riwayat",
            ),

            const NavItem(
              icon: Icons.calendar_today,
              title: "Booking",
            ),

            const NavItem(
              icon: Icons.person,
              title: "Profil",
            ),
          ],
        ),
      ),
    );
  }

  Widget spesialisItem(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),

      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: Row(
        children: [

          Container(
            width: 60,
            height: 60,

            decoration: const BoxDecoration(
              color: Color(0xFFEFF1FF),
              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              size: 28,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const NavItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Icon(
          icon,
          size: 28,
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}