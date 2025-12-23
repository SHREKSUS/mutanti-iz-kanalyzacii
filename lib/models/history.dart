class History {
  final int id;
  final String date;
  final String title;
  final String logo;
  final String description;
  final bool isActive;

  History({
    required this.id,
    required this.date,
    required this.title,
    required this.logo,
    required this.description,
    required this.isActive,
  });

  factory History.fromJson(Map<String, dynamic> json) {
    return History(
      id: json['id'],
      date: json['date'],
      title: json['title'],
      logo: json['logo'],
      description: json['description'],
      isActive: json['isActive'] ?? false,
    );
  }
}

