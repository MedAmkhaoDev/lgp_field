enum AnnouncementPriority { high, normal, low }

class Announcement {
  final String id;
  final String title;
  final String content;
  final DateTime date;
  final AnnouncementPriority priority;
  final bool isRead;

  const Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.priority,
    required this.isRead,
  });

  Announcement copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? date,
    AnnouncementPriority? priority,
    bool? isRead,
  }) {
    return Announcement(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      priority: priority ?? this.priority,
      isRead: isRead ?? this.isRead,
    );
  }
}
