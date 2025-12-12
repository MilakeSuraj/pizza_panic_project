class Pizza {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;

  Pizza({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });

  factory Pizza.fromJson(Map<String, dynamic> j) => Pizza(
        id: j['id'],
        name: j['name'],
        description: j['description'],
        price: (j['price'] as num).toDouble(),
        image: j['image'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'image': image,
      };
}
