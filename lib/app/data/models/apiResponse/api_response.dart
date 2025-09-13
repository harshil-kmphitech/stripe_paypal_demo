import 'package:get/get.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:stripe_demo/app/utils/helpers/exception/exception.dart';

part 'api_response.g.dart';

ApiResponse deserializeApiResponse(Map<String, dynamic> json) =>
    ApiResponse.fromJson(json);

@JsonSerializable()
class ApiResponse {
  const ApiResponse({
    required this.version,
    required this.statusCode,
    required this.isSuccess,
    required this.message,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  final String version;
  final num statusCode;
  final bool isSuccess;
  final String message;

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);

  void showToast({String? message}) {
    Get.showSnackbar(AppSuccessSnackBar(message: message ?? this.message));
  }
}
