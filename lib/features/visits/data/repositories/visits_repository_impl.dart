import 'package:fpdart/fpdart.dart';
import 'package:lgp_field/core/error/failures.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';
import 'package:lgp_field/features/visits/domain/repositories/visits_repository.dart';

import 'package:lgp_field/features/visits/data/datasources/visits_local_data_source.dart';
import 'package:lgp_field/features/visits/data/models/visit_model.dart';

class VisitsRepositoryImpl implements VisitsRepository {
  final VisitsLocalDataSource localDataSource;

  VisitsRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<Visit>>> getVisits() async {
    try {
      final visitModels = await localDataSource.getVisits();
      final visits = visitModels.map((m) => m.toEntity()).toList();
      return Right(visits);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateStatus(
    String visitId,
    VisitStatus status,
  ) async {
    try {
      await localDataSource.updateVisitStatus(visitId, status);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addVisit(Visit visit) async {
    try {
      final visitModel = VisitModel.fromEntity(visit);
      await localDataSource.addVisit(visitModel);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
