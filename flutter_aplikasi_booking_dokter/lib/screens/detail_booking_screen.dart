import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'riwayat_booking_screen.dart';

class DetailBookingScreen extends StatelessWidget {
  final String namaDokter;
  final String spesialis;
  final String tanggal;
  final String jam;
  final String harga;
  final String foto;

  const DetailBookingScreen({
    super.key,
    required this.namaDokter,
    required this.spesialis,
    required this.tanggal,
    required this.jam,
    required this.harga,
    required this.foto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Detail Booking",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme:
            const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// HEADER DOKTER
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 50,
                    backgroundImage:
                        AssetImage(foto),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    namaDokter,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    spesialis,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 214, 255, 178),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "BOOKING BERHASIL",
                      style: TextStyle(
                        color: Color.fromARGB(255, 98, 255, 0),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// DETAIL BOOKING
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  detailItem(
                    Icons.calendar_month,
                    "Tanggal",
                    tanggal,
                  ),

                  const Divider(),

                  detailItem(
                    Icons.access_time,
                    "Jam",
                    jam,
                  ),

                  const Divider(),

                  detailItem(
                    Icons.location_on,
                    "Lokasi",
                    "Klinik MedCal Jakarta",
                  ),

                  const Divider(),

                  detailItem(
                    Icons.confirmation_number,
                    "No Antrian",
                    "PD001",
                  ),

                  const Divider(),

                  detailItem(
                    Icons.payments,
                    "Biaya",
                    harga,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

SizedBox(
  width: double.infinity,
  height: 55,

  child: OutlinedButton(
    onPressed: () {

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Batalkan Booking"),
            content: const Text(
              "Yakin ingin membatalkan booking ini?",
            ),
            actions: [

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Tidak"),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const RiwayatBookingScreen(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text("Ya"),
              ),
            ],
          );
        },
      );
    },

    style: OutlinedButton.styleFrom(
      side: const BorderSide(
        color: Colors.red,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),

    child: const Text(
      "Batalkan Booking",
      style: TextStyle(
        color: Colors.red,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),        ],
        ),
      ),

      /// NAVBAR
      bottomNavigationBar: Container(
        height: 80,
        color: Colors.white,

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,

          children: [

            InkWell(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HomeScreen(
                      nama: "Diva",
                    ),
                  ),
                  (route) => false,
                );
              },
              child: const Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(Icons.home),
                  SizedBox(height: 5),
                  Text("Home"),
                ],
              ),
            ),

            const Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calendar_today,
                  color: Color(0xFF4A6CF7),
                ),
                SizedBox(height: 5),
                Text(
                  "Booking",
                  style: TextStyle(
                    color: Color(0xFF4A6CF7),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      children: [

        Icon(
          icon,
          color: const Color(0xFF4A6CF7),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}