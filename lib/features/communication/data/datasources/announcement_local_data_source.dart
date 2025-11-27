import 'package:isar/isar.dart';
import 'package:lgp_field/core/local_storage/isar_service.dart';
import 'package:lgp_field/features/communication/data/models/announcement_model.dart';
import 'package:lgp_field/features/communication/domain/entities/announcement.dart';
import 'package:uuid/uuid.dart';

class AnnouncementLocalDataSource {
  final IsarService _isarService;

  AnnouncementLocalDataSource(this._isarService);

  Future<List<AnnouncementModel>> getAnnouncements() async {
    final isar = await _isarService.db;
    final announcements = await isar.announcementModels.where().findAll();

    if (announcements.isEmpty) {
      await _seedAnnouncements();
      return await isar.announcementModels.where().findAll();
    }

    return announcements;
  }

  Future<void> markAsRead(String id) async {
    final isar = await _isarService.db;
    await isar.writeTxn(() async {
      final announcement = await isar.announcementModels
          .filter()
          .announcementIdEqualTo(id)
          .findFirst();

      if (announcement != null) {
        announcement.isRead = true;
        await isar.announcementModels.put(announcement);
      }
    });
  }

  Future<void> _seedAnnouncements() async {
    final isar = await _isarService.db;
    final announcements = [
      AnnouncementModel()
        ..announcementId = const Uuid().v4()
        ..title = 'Welcome to FieldForce'
        ..content =
            'We are excited to have you on board. Please complete your profile.'
        ..date = DateTime.now().subtract(const Duration(days: 2))
        ..priority = AnnouncementPriority.normal
        ..isRead = true,
      AnnouncementModel()
        ..announcementId = const Uuid().v4()
        ..title = 'Policy Update: Expense Claims'
        ..content =
            'All expense claims above \$50 now require a receipt photo. Please ensure you attach one when submitting.'
        ..date = DateTime.now().subtract(const Duration(hours: 5))
        ..priority = AnnouncementPriority.high
        ..isRead = false,
      AnnouncementModel()
        ..announcementId = const Uuid().v4()
        ..title = 'System Maintenance'
        ..content =
            'The server will be down for maintenance on Sunday from 2 AM to 4 AM.'
        ..date = DateTime.now().subtract(const Duration(days: 1))
        ..priority = AnnouncementPriority.low
        ..isRead = false,
    ];

    await isar.writeTxn(() async {
      await isar.announcementModels.putAll(announcements);
    });
  }
}
