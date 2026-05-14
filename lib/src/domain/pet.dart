class Pet {
  final String id;
  final String name;
  final String species;
  final int age;
  final String ownerId;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.age,
    required this.ownerId,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'species': species,
    'age': age,
    'ownerId': ownerId,
  };

  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'] as String,
      name: map['name'] as String,
      species: map['species'] as String,
      age: map['age'] as int,
      ownerId: map['ownerId'] as String,
    );
  }

  @override
  String toString() => '$name ($species), $age лет';
}