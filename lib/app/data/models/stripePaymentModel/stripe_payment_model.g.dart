// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stripe_payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StripeCreatePaymentLinkResponse _$StripeCreatePaymentLinkResponseFromJson(
        Map<String, dynamic> json) =>
    StripeCreatePaymentLinkResponse(
      data: PaymentData.fromJson(json['data'] as Map<String, dynamic>),
      version: json['version'] as String,
      statusCode: json['statusCode'] as num,
      isSuccess: json['isSuccess'] as bool,
      message: json['message'] as String,
    );

Map<String, dynamic> _$StripeCreatePaymentLinkResponseToJson(
        StripeCreatePaymentLinkResponse instance) =>
    <String, dynamic>{
      'version': instance.version,
      'statusCode': instance.statusCode,
      'isSuccess': instance.isSuccess,
      'message': instance.message,
      'data': instance.data,
    };

PaymentData _$PaymentDataFromJson(Map<String, dynamic> json) => PaymentData(
      clientSecret: json['clientSecret'] as String?,
      callback: json['callback'] as String?,
      publicKey: json['publicKey'] as String?,
    );

Map<String, dynamic> _$PaymentDataToJson(PaymentData instance) =>
    <String, dynamic>{
      'clientSecret': instance.clientSecret,
      'callback': instance.callback,
      'publicKey': instance.publicKey,
    };
