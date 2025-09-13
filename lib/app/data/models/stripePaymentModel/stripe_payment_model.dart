// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'package:json_annotation/json_annotation.dart';
import 'package:stripe_demo/app/data/models/apiResponse/api_response.dart';

part 'stripe_payment_model.g.dart';

StripeCreatePaymentLinkResponse deserializeStripeCreatePaymentLinkResponse(
        Map<String, dynamic> json) =>
    StripeCreatePaymentLinkResponse.fromJson(json);

Map<String, dynamic> serializeStripeCreatePaymentLinkResponse(
        StripeCreatePaymentLinkResponse model) =>
    model.toJson();

@JsonSerializable()
class StripeCreatePaymentLinkResponse extends ApiResponse {
  PaymentData data;

  StripeCreatePaymentLinkResponse({
    required this.data,
    required super.version,
    required super.statusCode,
    required super.isSuccess,
    required super.message,
  });

  factory StripeCreatePaymentLinkResponse.fromJson(Map<String, dynamic> json) =>
      _$StripeCreatePaymentLinkResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$StripeCreatePaymentLinkResponseToJson(this);
}

@JsonSerializable()
class PaymentData {
  @JsonKey(name: 'clientSecret')
  String? clientSecret;
  String? callback;
  @JsonKey(name: 'publicKey')
  String? publicKey;

  PaymentData({
    this.clientSecret,
    this.callback,
    this.publicKey,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) =>
      _$PaymentDataFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentDataToJson(this);
}
