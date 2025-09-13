// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'package:json_annotation/json_annotation.dart';
import 'package:stripe_demo/app/data/models/apiResponse/api_response.dart';

part 'paypal_create_link_response.g.dart';

PayPalCreateLinkResponse deserializePayPalCreateLinkResponse(
        Map<String, dynamic> json) =>
    PayPalCreateLinkResponse.fromJson(json);

Map<String, dynamic> serializePayPalCreateLinkResponse(
        PayPalCreateLinkResponse model) =>
    model.toJson();

@JsonSerializable()
class PayPalCreateLinkResponse extends ApiResponse {
  PayPalData data;

  PayPalCreateLinkResponse({
    required this.data,
    required super.version,
    required super.statusCode,
    required super.isSuccess,
    required super.message,
  });

  factory PayPalCreateLinkResponse.fromJson(Map<String, dynamic> json) =>
      _$PayPalCreateLinkResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PayPalCreateLinkResponseToJson(this);
}

@JsonSerializable()
class PayPalData {
  @JsonKey(name: 'redirectURL')
  String? redirectURL;

  PayPalData({
    this.redirectURL,
  });

  factory PayPalData.fromJson(Map<String, dynamic> json) =>
      _$PayPalDataFromJson(json);

  Map<String, dynamic> toJson() => _$PayPalDataToJson(this);
}
