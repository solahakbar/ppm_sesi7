class Announcement {
  final String id;
  final String title;
  final String content;
  final String category;
  final String date;
  final bool isImportant;

  const Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.date,
    this.isImportant = false,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      category: json['category'] as String? ?? 'Umum',
      date: json['date'] as String? ?? '',
      isImportant: json['isImportant'] as bool? ?? false,
    );
  }
}
