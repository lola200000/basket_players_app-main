class Player {
  final int id;
  final String image;
  final String name;
  final int age;

  Player({
    required this.id,
    required this.image,
    required this.name,
    required this.age,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      image: json['image'],
      name: "${json['firstName']} ${json['lastName']}",
      age: json['age'],
    );
  }
}
