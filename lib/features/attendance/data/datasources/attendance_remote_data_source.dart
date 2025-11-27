import 'package:dio/dio.dart';
import 'package:lgp_field/features/attendance/data/models/attendance_record.dart';
import 'package:retrofit/retrofit.dart';

part 'attendance_remote_data_source.g.dart';

@RestApi()
abstract class AttendanceRemoteDataSource {
  factory AttendanceRemoteDataSource(Dio dio, {String baseUrl}) =
      _AttendanceRemoteDataSource;

  @POST('/attendance/sync')
  Future<void> syncAttendance(@Body() List<AttendanceRecord> records);
}
