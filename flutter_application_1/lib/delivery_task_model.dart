class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;
  final String? destination;

  const DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
    this.destination,
  });

  // Factory constructor sesuai JSON contoh:
  // {
  //  "id": 101,
  //  "resi": "LOG-8821",
  //  "penerima": "Budi Santoso",
  //  "is_delivered": false
  // }
  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] is int ? json['id'] as int : int.parse(json['id'].toString()),
      resi: json['resi']?.toString() ?? '',
      penerima: json['penerima']?.toString() ?? '',
      isDelivered: json['is_delivered'] == true || json['isDelivered'] == true,
      destination: json['destination']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'resi': resi,
        'penerima': penerima,
        'is_delivered': isDelivered,
        if (destination != null) 'destination': destination,
      };
}
