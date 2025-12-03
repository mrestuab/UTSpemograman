import 'dart:async';
import 'delivery_task_model.dart';

/// ApiService sekarang menggunakan data mock lokal untuk memudahkan
/// pengembangan dan menghindari kebutuhan menambahkan paket `http`.
class ApiService {
  /// Mengembalikan daftar tugas pengiriman (mock). Simulasikan delay jaringan.
  Future<List<DeliveryTask>> fetchDeliveryTasks() async {
    await Future.delayed(const Duration(seconds: 1)); // simulasi network

    // Mock JSON data (sesuai format soal)
    final List<Map<String, dynamic>> mockJson = [
      {
        'id': 101,
        'resi': 'INV-2024001',
        'penerima': 'Budi Santoso',
        'is_delivered': false,
        'destination': 'Jl. Merdeka No. 10, Bandung'
      },
      {
        'id': 102,
        'resi': 'INV-2024002',
        'penerima': 'Siti Aminah',
        'is_delivered': true,
        'destination': 'Jl. Asia Afrika No. 5, Bandung'
      },
    ];

    return mockJson.map((e) => DeliveryTask.fromJson(e)).toList();
  }
}
