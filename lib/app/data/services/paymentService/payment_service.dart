import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stripe_demo/app/data/models/apiResponse/api_response.dart';
import 'package:stripe_demo/app/data/models/authModel/auth_model.dart';
import 'package:stripe_demo/app/data/models/paypalPaymentModel/paypal_create_link_response.dart';
import 'package:stripe_demo/app/data/models/stripePaymentModel/stripe_payment_model.dart';
import 'package:stripe_demo/app/global/app_config.dart';

part 'payment_service.g.dart';

/// Add base Url here..
@RestApi(parser: Parser.FlutterCompute, baseUrl: AppConfig.baseUrl)
@lazySingleton
abstract class PaymentService {
  @factoryMethod
  factory PaymentService(Dio dio) = _PaymentService;

  @POST(EndPoints.createPaymentLink)
  Future<StripeCreatePaymentLinkResponse> createPaymentLink({
    @Part() required int amount,
    @Part() required String transactionType,
    @Part() required String desc,
  });

  @POST(EndPoints.login)
  Future<AuthModel> login({
    @Part() required String email,
    @Part() required String pass,
  });

  @POST(EndPoints.register)
  Future<AuthModel> register({
    @Part() required String name,
    @Part() required String email,
    @Part() required String pass,
  });

  @GET(EndPoints.createPayPalPaymentLink)
  Future<PayPalCreateLinkResponse> createPayPalPaymentLink({
    @Query('amount') required int amount,
  });

  @POST(EndPoints.paymentWithdraw)
  Future<ApiResponse> paymentWithdraw({
    @Part() required int amount,
  });

  @POST(EndPoints.addBankDetail)
  Future<ApiResponse> addBankDetails({
    @Part() required String fname,
    @Part() required String lname,
    @Part() required String phone,
    @Part() required String iso,
    @Part() required String countryFlag,
    @Part() required String email,
    @Part() required String bdate,
    @Part() required String bmonth,
    @Part() required String byear,
    @Part() required String identityNumber,
    @Part() required String address,
    @Part() required String city,
    @Part() required String state,
    @Part() required String country,
    @Part() required String bankAccountNumber,
    @Part() required String pincode,
    @Part() required String routing_number,
    @Part(contentType: 'image/png') required File frontImage,
    @Part(contentType: 'image/png') File? backImage,
  });
}
