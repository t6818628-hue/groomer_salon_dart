class Groomer {
  final String id;
  final String name;
  final String phone;
  final int experienceYears;

  const Groomer({
    required this.id,
    required this.name,
    required this.phone,
    required this.experienceYears,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'phone': phone,
    'experienceYears': experienceYears,
  };

  factory Groomer.fromMap(Map<String, dynamic> map) {
    return Groomer(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      experienceYears: map['experienceYears'] as int,
    );
  }

  @override
  String toString() => '$name - опыт: $experienceYears лет';
}