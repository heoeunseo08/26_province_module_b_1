class CardModel {
  final int number;
  final String name;
  final String storytelling;
  final String image;

  CardModel(
      {required this.number, required this.name, required this.storytelling, required this.image});

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      number: json["number"],
      name: json["name"],
      storytelling: json["storytelling"],
      image: json["image"],);
  }
}
