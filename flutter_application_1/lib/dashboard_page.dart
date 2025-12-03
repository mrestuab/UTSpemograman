import 'package:flutter/material.dart';
import 'package:flutter_application_1/api_service.dart';
import 'package:flutter_application_1/delivery_task_model.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // instance ApiService
  final ApiService _apiService = ApiService();
  // future untuk hasil fetch
  late Future<List<DeliveryTask>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    // panggil API (mock)
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Dashboard'),
        backgroundColor: Colors.blueAccent,
        actions: [ 
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Aksi logout akan ditambahkan pada modul selanjutnya
              Navigator.pop(context);
            },
          ),
        ],
      ),
      // REPLACED: ListView statis -> FutureBuilder
      body: FutureBuilder<List<DeliveryTask>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          // 1) ConnectionState.waiting
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2) snapshot.hasError
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // 3) snapshot.hasData
          final data = snapshot.data;
          if (data != null && data.isNotEmpty) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final DeliveryTask task = data[index];
                final bool delivered = task.isDelivered;
                final String subtitleText = task.destination?.isNotEmpty == true
                    ? task.destination! // gunakan destination jika ada
                    : task.penerima; // fallback ke penerima

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const Icon(
                      Icons.local_shipping,
                      size: 36,
                    ),
                    title: Text(
                      task.resi,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(subtitleText),
                    trailing: Text(
                      delivered ? 'Terkirim' : 'Proses',
                      style: TextStyle(
                        color: delivered ? Colors.green : Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      // placeholder: bisa ditambahkan navigasi ke detail
                    },
                  ),
                );
              },
            );
          }

          // data kosong
          return const Center(child: Text('Tidak ada data pengiriman.'));
        },
      ),
    );
  }
}