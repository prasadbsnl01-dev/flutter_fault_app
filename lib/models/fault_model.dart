class Fault {
  final String id;
  final String name;
  final String phone;
  final String category;
  final String description;
  final String photoPath;
  String status;

  Fault({
    required this.id,
    required this.name,
    required this.phone,
    required this.category,
    required this.description,
    required this.photoPath,
    required this.status,
  });
}
