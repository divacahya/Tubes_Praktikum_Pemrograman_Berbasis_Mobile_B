import 'package:flutter/material.dart';
import 'home_screen.dart';

class RiwayatBookingScreen extends StatelessWidget {

  final String? namaDokter;
  final String? spesialis;
  final String? tanggal;
  final String? jam;
  final String? harga;
  final String? status;

  const RiwayatBookingScreen({
    super.key,
    this.namaDokter,
    this.spesialis,
    this.tanggal,
    this.jam,
    this.harga,
    this.status,
  });
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF5F7FB),

    appBar: AppBar(
      backgroundColor: Colors.white,
      elevation: 0,

leading: IconButton(
  icon: const Icon(
    Icons.arrow_back_ios,
    color: Colors.black,
  ),
  onPressed: () {
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => const HomeScreen(
      nama: "Diva",
    ),
  ),
);  },
),
      centerTitle: true,

      title: const Text(
        "Riwayat Booking",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    body: ListView(
      padding: const EdgeInsets.all(20),

      children: [

        const Text(
          "Riwayat Konsultasi",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          "Lihat seluruh riwayat booking dokter Anda",
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 20),

        /// Statistik
        Row(
          children: [

            Expanded(
              child: statisticCard(
                "12",
                "Selesai",
                Colors.green,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: statisticCard(
                "3",
                "Dibatalkan",
                Colors.red,
              ),
            ),
          ],
        ),

        const SizedBox(height: 25),

        riwayatCard(
          namaDokter: "dr. Galuh Aufa, Sp.PD",
          spesialis: "Penyakit Dalam",
          tanggal: "20 Juni 2026",
          jam: "10.00 WIB",
          harga: "Rp150.000",
          status: "Selesai",
          warna: Colors.green,
        ),

        riwayatCard(
          namaDokter: "dr. Sarah Putri, Sp.A",
          spesialis: "Spesialis Anak",
          tanggal: "15 Juni 2026",
          jam: "14.00 WIB",
          harga: "Rp120.000",
          status: "Selesai",
          warna: Colors.green,
        ),

        riwayatCard(
          namaDokter: "dr. Andi Prasetyo",
          spesialis: "Jantung",
          tanggal: "12 Juni 2026",
          jam: "09.00 WIB",
          harga: "Rp180.000",
          status: "Dibatalkan",
          warna: Colors.red,
        ),
      ],
    ),
  );
}
  Widget statisticCard(
    String jumlah,
    String title,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),

      child: Column(
        children: [

          Text(
            jumlah,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget riwayatCard({
    required String namaDokter,
    required String spesialis,
    required String tanggal,
    required String jam,
    required String harga,
    required String status,
    required Color warna,
  }) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              CircleAvatar(
                radius: 28,
                backgroundColor:
                    warna.withOpacity(0.1),
                child: Icon(
                  Icons.person,
                  color: warna,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      namaDokter,
                      style: const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    Text(
                      spesialis,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color:
                      warna.withOpacity(0.1),
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

                child: Text(
                  status,
                  style: TextStyle(
                    color: warna,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          Row(
            children: [

              const Icon(
                Icons.calendar_today,
                size: 18,
                color: Colors.grey,
              ),

              const SizedBox(width: 8),

              Text(tanggal),

              const Spacer(),

              const Icon(
                Icons.access_time,
                size: 18,
                color: Colors.grey,
              ),

              const SizedBox(width: 8),

              Text(jam),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [

              const Text(
                "Biaya Konsultasi",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              Text(
                harga,
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}