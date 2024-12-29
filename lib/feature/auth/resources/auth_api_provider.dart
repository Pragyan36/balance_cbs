import 'package:collector_app/common/http/api_provider.dart';
import 'package:collector_app/common/utils/url_utils.dart';

class AuthApiProvider {
  final ApiProvider apiProvider;

  final String baseUrl;

  const AuthApiProvider({
    required this.apiProvider,
    required this.baseUrl,
  });

  // Future<dynamic> fetchProfile({required String token}) async {
  //   return await apiProvider.get('$baseUrl/user/profile', token: token);
  // }

  // Future<dynamic> sendNotificationToken(
  //     {required String notificationToken, required String token}) async {
  //   final param = {"token": notificationToken};
  //   return await apiProvider.post(
  //     '$baseUrl/auth/firebase',
  //     param,
  //     token: token,
  //   );
  // }

  Future<dynamic> loginUser({
    required String username,
    required String password,
    required String deviceUUID,
    String? otpCode,
  }) async {
    final body = {
      "password": password,
      "grant_type": "password",
      "deviceUniqueIdentifier": deviceUUID
    };
    if (otpCode != null) {
      body['otp'] = otpCode;
    }

    final uri = UrlUtils.getUri(url: "${baseUrl}oauth/token", params: body);
    return await apiProvider.post(
      uri.toString(),
      {},
    );
  }

  Future<dynamic> validateCoOperative({
    required String username,
  }) async {
    // final _body = {
    //   "mobileNumber": username,
    // };

    final uri =
        "${baseUrl}ismart/getBanks?mobileNumber=$username&channelPartner=";
    return await apiProvider.post(
      uri.toString(),
      {},
      header: {
        "token": "VCGFVBJHKUIY&*T^YBH NMKJLIYUHGVBH NMKJIGYUV B",
      },
    );
  }

  Future<dynamic> setUserToken({
    required String token,
    // required String deviceId,
    required String appVersion,
    required String userToken,
  }) async {
    final url = "$baseUrl/api/setdevicetoken/";

    final body = {
      "fcmserver_identifier": "android",
      "device_token": token,
      "version": appVersion,
    };

    final url0 = UrlUtils.getUri(url: url, params: body);
    return await apiProvider.post(
      url0.toString(),
      {},
      token: userToken,
    );
  }
}
