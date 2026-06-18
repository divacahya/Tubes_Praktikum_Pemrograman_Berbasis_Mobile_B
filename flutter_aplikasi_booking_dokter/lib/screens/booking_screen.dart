import 'package:flutter/material.dart';
import 'spesialis_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {

  String searchText = "";

  final List<Map<String, String>> doctorList = [
    {
      "nama": "dr. Galuh Aufa, Sp.PD",
      "spesialis": "Penyakit Dalam",
      "harga": "Rp180.000",
    },
    {
      "nama": "dr. Ghifar Januar, Sp.A",
      "spesialis": "Anak",
      "harga": "Rp150.000",
    },
    {
      "nama": "drg. Rina Kartika, Sp.KG",
      "spesialis": "Gigi",
      "harga": "Rp120.000",
    },
    {
      "nama": "dr. Editya Wardaningtias, Sp.OG",
      "spesialis": "Kandungan & Kebidanan",
      "harga": "Rp150.000",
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
                      "Konsultasi Booking",
                      style: TextStyle(
                        fontSize: 24,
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
                    BorderRadius.circular(15),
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
    hintText: "Cari dokter/spesialis",
  ),
),            ),

            const SizedBox(height: 20),

            /// BANNER
            Container(
              height: 150,
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: const Color(0xFFF1F3FF),
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Row(
                children: [

                  const Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [

                        Text(
                          "Konsultasi dengan dokter terbaik",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "Pilih dokter sesuai kebutuhan anda",
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    width: 130,
                    height: 130,
                    child: Image.asset(
                      "assets/images/booking-konsul.png",
                      fit: BoxFit.contain,
                      errorBuilder:
                          (_, __, ___) =>
                              const Icon(
                        Icons.medical_services,
                        size: 80,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),

const SizedBox(height: 25),

/// KATEGORI SPESIALIS
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [

    categoryItem(
      Icons.coronavirus,
      "Penyakit\nDalam",
    ),

    categoryItem(
      Icons.child_care,
      "Anak",
    ),

    categoryItem(
      Icons.medical_services,
      "Gigi",
    ),

    categoryItem(
      Icons.favorite_outline,
      "Jantung",
    ),

GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SpesialisScreen(),
      ),
    );
  },
  child: categoryItem(
    Icons.more_horiz,
    "Lainnya",
  ),
),
  ],
),

const SizedBox(height: 30),

const Text(
  "Dokter Tersedia",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),
            const SizedBox(height: 15),
...doctorList.where((doctor) {
  final keyword =
      searchText.toLowerCase();

  return doctor["nama"]!
          .toLowerCase()
          .contains(keyword) ||
      doctor["spesialis"]!
          .toLowerCase()
          .contains(keyword);
}).map((doctor) {
  return doctorCard(
    doctor["nama"]!,
    doctor["spesialis"]!,
    doctor["harga"]!,
  );
}).toList(),
            const SizedBox(height: 100),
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
                Navigator.pop(context);
              },
              child: navItem(
                Icons.home,
                "Home",
                false,
              ),
            ),

            navItem(
              Icons.receipt_long,
              "Riwayat",
              false,
            ),

            navItem(
              Icons.calendar_today,
              "Booking",
              false,
            ),

            navItem(
              Icons.person,
              "Profil",
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget doctorCard(
    String nama,
    String spesialis,
    String harga,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(15),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Row(
        children: [

          const CircleAvatar(
            radius: 30,
            child: Icon(Icons.person),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  nama,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Text(spesialis),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,

            children: [

              const Text(
                "Mulai dari",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              Text(
                harga,
                style: const TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
Widget categoryItem(
  IconData icon,
  String title,
) {
  return Column(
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
          size: 30,
          color: Colors.black87,
        ),
      ),

      const SizedBox(height: 8),

      SizedBox(
        width: 70,
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}
  Widget navItem(
    IconData icon,
    String title,
    bool active,
  ) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Icon(
          icon,
          size: 28,
          color: active
              ? const Color(0xFF4A6CF7)
              : Colors.black,
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active
                ? const Color(0xFF4A6CF7)
                : Colors.black,
          ),
        ),
      ],
    );
  }
}