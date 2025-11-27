import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';

abstract class VisitsRepository {
  Future<Either<Failure, List<Visit>>> getVisits();
  Future<Either<Failure, void>> updateStatus(
    String visitId,
    VisitStatus status,
  );
  Future<Either<Failure, void>> addVisit(Visit visit);
}
