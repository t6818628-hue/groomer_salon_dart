class GroomingService {
  final String id;
  final String title;
  final double price;
  final int durationMinutes;

  const GroomingService({
    required this.id,
    required this.title,
    required this.price,
    required this.durationMinutes,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'price': price,
    'durationMinutes': durationMinutes,
  };

  factory GroomingService.fromMap(Map<String, dynamic> map) {
    return GroomingService(
      id: map['id'] as String,
      title: map['title'] as String,
      price: map['price'] as double,
      durationMinutes: map['durationMinutes'] as int,
    );
  }

  @override
  String toString() => '$title - ${price}₽, ${durationMinutes}мин';
}