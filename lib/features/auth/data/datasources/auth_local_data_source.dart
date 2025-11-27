import 'package:isar/isar.dart';
import 'package:lgp_field/features/auth/data/models/user_model.dart';
import 'package:lgp_field/features/auth/data/models/user_session.dart';

class AuthLocalDataSource {
  final Isar isar;

  AuthLocalDataSource(this.isar);

  Future<void> saveSession(UserModel user, String token) async {
    final session = UserSession()
      ..token = token
      ..userId = user.id
      ..email = user.email
      ..name = user.name
      ..role = user.role;

    await isar.writeTxn(() async {
      await isar.userSessions.clear();
      await isar.userSessions.put(session);
    });
  }

  Future<UserSession?> getSession() async {
    return await isar.userSessions.where().findFirst();
  }

  Future<void> clearSession() async {
    await isar.writeTxn(() async {
      await isar.userSessions.clear();
    });
  }
}
