import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:lgp_field/features/auth/data/models/user_session.dart';
import 'package:lgp_field/features/attendance/data/models/attendance_record.dart';

import 'package:lgp_field/features/visits/data/models/visit_model.dart';
import 'package:lgp_field/features/tasks/data/models/task_model.dart';
import 'package:lgp_field/features/leave/data/models/leave_model.dart';
import 'package:lgp_field/features/expenses/data/models/expense_model.dart';
import 'package:lgp_field/features/communication/data/models/announcement_model.dart';
import 'package:lgp_field/features/location/data/models/mileage_model.dart';

class IsarService {
  late Future<Isar> db;

  IsarService() {
    db = openIsar();
  }

  Future<Isar> openIsar() async {
    if (Isar.instanceNames.isEmpty) {
      final dir = await getApplicationDocumentsDirectory();
      return await Isar.open(
        [
          UserSessionSchema,
          AttendanceRecordSchema,
          VisitModelSchema,
          TaskModelSchema,
          LeaveModelSchema,
          ExpenseModelSchema,
          AnnouncementModelSchema,
          MileageModelSchema,
        ],
        directory: dir.path,
        inspector: true,
      );
    }
    return Future.value(Isar.getInstance());
  }
}
