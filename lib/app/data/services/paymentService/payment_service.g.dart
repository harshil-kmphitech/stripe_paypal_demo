// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations

class _PaymentService implements PaymentService {
  _PaymentService(this._dio, {this.baseUrl, this.errorLogger}) {
    baseUrl ??= 'https://lb5x64q4-3030.inc1.devtunnels.ms/api/';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<StripeCreatePaymentLinkResponse> createPaymentLink({
    required int amount,
    required String transactionType,
    required String desc,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('amount', amount.toString()));
    _data.fields.add(MapEntry('transactionType', transactionType));
    _data.fields.add(MapEntry('desc', desc));
    final _options = _setStreamType<StripeCreatePaymentLinkResponse>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'payment/createPaymentLink',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late StripeCreatePaymentLinkResponse _value;
    try {
      _value = await compute(
        deserializeStripeCreatePaymentLinkResponse,
        _result.data!,
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<AuthModel> login({required String email, required String pass}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('email', email));
    _data.fields.add(MapEntry('pass', pass));
    final _options = _setStreamType<AuthModel>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'auth/login',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AuthModel _value;
    try {
      _value = await compute(deserializeAuthModel, _result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<AuthModel> register({
    required String name,
    required String email,
    required String pass,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('name', name));
    _data.fields.add(MapEntry('email', email));
    _data.fields.add(MapEntry('pass', pass));
    final _options = _setStreamType<AuthModel>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'auth/signUp',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AuthModel _value;
    try {
      _value = await compute(deserializeAuthModel, _result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<PayPalCreateLinkResponse> createPayPalPaymentLink({
    required int amount,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'amount': amount};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<PayPalCreateLinkResponse>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'paypal/pay',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late PayPalCreateLinkResponse _value;
    try {
      _value = await compute(
        deserializePayPalCreateLinkResponse,
        _result.data!,
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse> paymentWithdraw({required int amount}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('amount', amount.toString()));
    final _options = _setStreamType<ApiResponse>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'payment/withdraw',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse _value;
    try {
      _value = await compute(deserializeApiResponse, _result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse> addBankDetails({
    required String fname,
    required String lname,
    required String phone,
    required String iso,
    required String countryFlag,
    required String email,
    required String bdate,
    required String bmonth,
    required String byear,
    required String identityNumber,
    required String address,
    required String city,
    required String state,
    required String country,
    required String bankAccountNumber,
    required String pincode,
    required String routing_number,
    required File frontImage,
    File? backImage,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry('fname', fname));
    _data.fields.add(MapEntry('lname', lname));
    _data.fields.add(MapEntry('phone', phone));
    _data.fields.add(MapEntry('iso', iso));
    _data.fields.add(MapEntry('countryFlag', countryFlag));
    _data.fields.add(MapEntry('email', email));
    _data.fields.add(MapEntry('bdate', bdate));
    _data.fields.add(MapEntry('bmonth', bmonth));
    _data.fields.add(MapEntry('byear', byear));
    _data.fields.add(MapEntry('identityNumber', identityNumber));
    _data.fields.add(MapEntry('address', address));
    _data.fields.add(MapEntry('city', city));
    _data.fields.add(MapEntry('state', state));
    _data.fields.add(MapEntry('country', country));
    _data.fields.add(MapEntry('bankAccountNumber', bankAccountNumber));
    _data.fields.add(MapEntry('pincode', pincode));
    _data.fields.add(MapEntry('routing_number', routing_number));
    _data.files.add(
      MapEntry(
        'frontImage',
        MultipartFile.fromFileSync(
          frontImage.path,
          filename: frontImage.path.split(Platform.pathSeparator).last,
          contentType: DioMediaType.parse('image/png'),
        ),
      ),
    );
    if (backImage != null) {
      if (backImage != null) {
        _data.files.add(
          MapEntry(
            'backImage',
            MultipartFile.fromFileSync(
              backImage.path,
              filename: backImage.path.split(Platform.pathSeparator).last,
              contentType: DioMediaType.parse('image/png'),
            ),
          ),
        );
      }
    }
    final _options = _setStreamType<ApiResponse>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'payment/addBankDetail',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse _value;
    try {
      _value = await compute(deserializeApiResponse, _result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
