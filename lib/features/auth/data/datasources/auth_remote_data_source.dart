import 'package:dio/dio.dart';
import 'package:lgp_field/features/auth/data/models/login_response.dart';
import 'package:lgp_field/features/auth/data/models/refresh_token_response.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_remote_data_source.g.dart';

@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio, {String baseUrl}) =
      _AuthRemoteDataSource;

  @POST('/auth/login')
  Future<LoginResponse> login(@Body() Map<String, dynamic> body);

  @POST('/auth/refresh')
  Future<RefreshTokenResponse> refreshToken(@Body() Map<String, dynamic> body);
}
