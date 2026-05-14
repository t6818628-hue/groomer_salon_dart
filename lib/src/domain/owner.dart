class Owner {
  final String id;
  final String name;
  final String phone;

  const Owner({
    required this.id,
    required this.name,
    required this.phone,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'phone': phone,
  };

  factory Owner.fromMap(Map<String, dynamic> map) {
    return Owner(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
    );
  }

  @override
  String toString() => '$name - $phone';
}