import 'package:isar/isar.dart';

part 'user_session.g.dart';

@collection
class UserSession {
  Id id = Isar.autoIncrement;

  late String token;
  late String userId;
  late String email;
  late String name;
  late String role;
}
