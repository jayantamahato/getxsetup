import 'package:imagegen/core/app_result/result.dart';
import 'package:imagegen/core/network/http_client.dart';

class OnBoardingRepositories {
  final HttpClient client;
  OnBoardingRepositories({required this.client});

  Future<AppResult<bool>> verifyToken() async {
    return await client.request(endpoint: 'verify-token', method: Method.get);
  }
}
