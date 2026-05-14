class Supply {
  final String id;
  final String name;
  final int quantity;
  final double price;

  const Supply({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'quantity': quantity,
    'price': price,
  };

  factory Supply.fromMap(Map<String, dynamic> map) {
    return Supply(
      id: map['id'] as String,
      name: map['name'] as String,
      quantity: map['quantity'] as int,
      price: map['price'] as double,
    );
  }

  @override
  String toString() => '$name - $quantity шт.';
}