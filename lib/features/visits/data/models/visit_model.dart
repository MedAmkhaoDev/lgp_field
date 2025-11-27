import 'package:isar/isar.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';

part 'visit_model.g.dart';

@collection
class VisitModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String visitId;

  late String clientName;
  late String address;
  late DateTime date;

  @Enumerated(EnumType.name)
  late VisitStatus status;

  late String? notes; // Added notes field
  late String? photoPath;
  late String? signaturePath;
  late bool isSynced;
  late double? latitude;
  late double? longitude;

  Visit toEntity() {
    return Visit(
      id: visitId,
      clientName: clientName,
      address: address,
      date: date,
      status: status,
      notes: notes,
      photoPath: photoPath,
      signaturePath: signaturePath,
      isSynced: isSynced,
      latitude: latitude,
      longitude: longitude,
    );
  }

  static VisitModel fromEntity(Visit visit) {
    return VisitModel()
      ..visitId = visit.id
      ..clientName = visit.clientName
      ..address = visit.address
      ..date = visit.date
      ..status = visit.status
      ..notes = visit.notes
      ..photoPath = visit.photoPath
      ..signaturePath = visit.signaturePath
      ..isSynced = visit.isSynced
      ..latitude = visit.latitude
      ..longitude = visit.longitude;
  }

  Map<String, dynamic> toJson() {
    return {
      'visitId': visitId,
      'clientName': clientName,
      'address': address,
      'date': date.toIso8601String(),
      'status': status.name,
      'notes': notes,
      'photoPath': photoPath,
      'signaturePath': signaturePath,
      'isSynced': isSynced,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
