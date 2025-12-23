class News {
  final int id;
  final String title;
  final String brief;
  final String image;
  final String content;

  News({
    required this.id,
    required this.title,
    required this.brief,
    required this.image,
    required this.content,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      brief: json['brief'],
      image: json['image'],
      content: json['content'],
    );
  }
}

