class Appointment {
  final String id;
  final String petId;
  final String groomerId;
  final String serviceId;
  final DateTime time;

  const Appointment({
    required this.id,
    required this.petId,
    required this.groomerId,
    required this.serviceId,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'petId': petId,
    'groomerId': groomerId,
    'serviceId': serviceId,
    'time': time.toIso8601String(),
  };

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] as String,
      petId: map['petId'] as String,
      groomerId: map['groomerId'] as String,
      serviceId: map['serviceId'] as String,
      time: DateTime.parse(map['time'] as String),
    );
  }

  @override
  String toString() => '${time.toLocal()}';
}