import 'package:supabase_flutter/supabase_flutter.dart';

class BookingService {
  final supabase =
      Supabase.instance.client;

  Future<void> saveBooking({
    required String namaPasien,
    required String umur,
    required String keluhan,
    required String namaDokter,
    required String spesialis,
    required String tanggal,
    required String jam,
    required String biaya,
  }) async {
    await supabase
        .from('bookings')
        .insert({
      "nama_pasien": namaPasien,
      "umur": umur,
      "keluhan": keluhan,
      "nama_dokter": namaDokter,
      "spesialis": spesialis,
      "tanggal_booking": tanggal,
      "jam_booking": jam,
      "biaya": biaya,
    });
  }

  Future<List<dynamic>> getBookings()
  async {
    return await supabase
        .from('bookings')
        .select()
        .order(
          'created_at',
          ascending: false,
        );
  }
}