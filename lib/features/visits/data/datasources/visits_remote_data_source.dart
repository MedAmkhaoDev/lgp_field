import 'package:dio/dio.dart';
import 'package:lgp_field/features/visits/data/models/visit_model.dart';
import 'package:retrofit/retrofit.dart';

part 'visits_remote_data_source.g.dart';

@RestApi()
abstract class VisitsRemoteDataSource {
  factory VisitsRemoteDataSource(Dio dio, {String baseUrl}) =
      _VisitsRemoteDataSource;

  @POST('/visits/sync')
  Future<void> syncVisits(@Body() List<VisitModel> visits);
}
