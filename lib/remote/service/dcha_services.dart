import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'response/base_response.dart';
import 'body/wash_body.dart';
import 'response/history_response.dart';
import 'response/wash_response.dart';

part 'dcha_services.g.dart';

@RestApi()
abstract class DchaServices {
  factory DchaServices(Dio dio, {String baseUrl}) = _DchaServices;

  @POST('/api/request')
  Future<BaseResponse<WashResponse>> postWash(
    @Body() WashBody body,
  );

  @GET('/api/request/my-request')
  Future<BaseResponse<HistoryResponse>> getMyRequest(
    @Query("limit") int limit,
    @Query("page") int? page,
    @Query("type") String? type,
  );
}
