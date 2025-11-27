import 'package:isar/isar.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';

part 'announcement_model.g.dart';

@collection
class AnnouncementModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String announcementId;

  late String title;
  late String content;
  late DateTime date;

  @Enumerated(EnumType.name)
  late AnnouncementPriority priority;

  late bool isRead;

  Announcement toEntity() {
    return Announcement(
      id: announcementId,
      title: title,
      content: content,
      date: date,
      priority: priority,
      isRead: isRead,
    );
  }

  static AnnouncementModel fromEntity(Announcement announcement) {
    return AnnouncementModel()
      ..announcementId = announcement.id
      ..title = announcement.title
      ..content = announcement.content
      ..date = announcement.date
      ..priority = announcement.priority
      ..isRead = announcement.isRead;
  }
}
