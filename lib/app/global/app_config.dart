class AppConfig {
  AppConfig._();

  static const String baseUrl = 'https://lb5x64q4-3030.inc1.devtunnels.ms/api/';
  static const sendTime = Duration(minutes: 1);
  static const receiveTime = Duration(minutes: 1);
  static const connectTime = Duration(seconds: 20);
}

class EndPoints {
  EndPoints._();
  static const refreshToken = '/auth/refreshToken';
  static const createPaymentLink = 'payment/createPaymentLink';
  static const login = 'auth/login';
  static const register = 'auth/signUp';
  static const createPayPalPaymentLink = 'paypal/pay';
  static const addBankDetail = 'payment/addBankDetail';
  static const paymentWithdraw = 'payment/withdraw';
}
