class WisataModel {
  final int id;
  final String name;
  final String location;
  final String image;
  final String description;
  final double rating;
  final String review;
  final String category;
  final String openDays;
  final String openTime;
  final int ticketPrice;

  const WisataModel({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.description,
    required this.rating,
    required this.review,
    required this.category,
    required this.openDays,
    required this.openTime,
    required this.ticketPrice,
  });
}