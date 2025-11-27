import 'package:equatable/equatable.dart';

class Visit extends Equatable {
  final String id;
  final String clientName;
  final String address;
  final DateTime date;
  final VisitStatus status;
  final String? notes;
  final String? photoPath;
  final String? signaturePath;
  final bool isSynced;
  final double? latitude;
  final double? longitude;

  const Visit({
    required this.id,
    required this.clientName,
    required this.address,
    required this.date,
    required this.status,
    this.notes,
    this.photoPath,
    this.signaturePath,
    this.isSynced = false,
    this.latitude,
    this.longitude,
  });

  Visit copyWith({
    String? id,
    String? clientName,
    String? address,
    DateTime? date,
    VisitStatus? status,
    String? notes,
    String? photoPath,
    String? signaturePath,
    bool? isSynced,
    double? latitude,
    double? longitude,
  }) {
    return Visit(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      address: address ?? this.address,
      date: date ?? this.date,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
      signaturePath: signaturePath ?? this.signaturePath,
      isSynced: isSynced ?? this.isSynced,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  List<Object?> get props => [
    id,
    clientName,
    address,
    date,
    status,
    notes,
    photoPath,
    signaturePath,
    isSynced,
    latitude,
    longitude,
  ];
}

enum VisitStatus { pending, inProgress, completed, cancelled }
