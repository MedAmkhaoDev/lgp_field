import 'package:equatable/equatable.dart';

class MileageRecord extends Equatable {
  final DateTime date;
  final double distanceInMeters;

  const MileageRecord({required this.date, required this.distanceInMeters});

  @override
  List<Object?> get props => [date, distanceInMeters];
}
