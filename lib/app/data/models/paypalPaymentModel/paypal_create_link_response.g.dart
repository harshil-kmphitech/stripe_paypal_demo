// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paypal_create_link_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayPalCreateLinkResponse _$PayPalCreateLinkResponseFromJson(
        Map<String, dynamic> json) =>
    PayPalCreateLinkResponse(
      data: PayPalData.fromJson(json['data'] as Map<String, dynamic>),
      version: json['version'] as String,
      statusCode: json['statusCode'] as num,
      isSuccess: json['isSuccess'] as bool,
      message: json['message'] as String,
    );

Map<String, dynamic> _$PayPalCreateLinkResponseToJson(
        PayPalCreateLinkResponse instance) =>
    <String, dynamic>{
      'version': instance.version,
      'statusCode': instance.statusCode,
      'isSuccess': instance.isSuccess,
      'message': instance.message,
      'data': instance.data,
    };

PayPalData _$PayPalDataFromJson(Map<String, dynamic> json) => PayPalData(
      redirectURL: json['redirectURL'] as String?,
    );

Map<String, dynamic> _$PayPalDataToJson(PayPalData instance) =>
    <String, dynamic>{
      'redirectURL': instance.redirectURL,
    };
