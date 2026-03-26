import 'dart:convert';
import 'dart:io';
import 'package:mvvm/data/app_exceptions.dart';
import 'package:mvvm/data/remote/services/BaseApiService.dart';
import 'package:http/http.dart' as http;

class Networkapiservice implements BaseApiServices {
  @override
  Future<dynamic> getGetApiResponse(String url) async {
    dynamic apiResponseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(Duration(seconds: 10));
      apiResponseJson = returnResponse(response);
      return apiResponseJson;
    } on SocketException {
      throw FetchDataException('No Internet exception');
    }
  }

  @override
  Future<dynamic> getPostApiResponse(String url, dynamic body) async {
    dynamic apiPostResponseJson;
    try {
      final response = await http
          .post(
            Uri.parse(url),
            body: jsonEncode(body),
            headers: Map.of({
              "Content-Type": "application/json",
              "x-api-key": "reqres_6feb7896c9e64d42b49979cbdf8fe44f",
            }),
          )
          .timeout(Duration(seconds: 10));
      apiPostResponseJson = returnResponse(response);
      return apiPostResponseJson;
    } on SocketException {
      throw FetchDataException('No Internet exception');
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      case 404:
        return "Not Found";
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        throw UnAuthorisedException(response.body.toString());
      default:
        throw FetchDataException('Error ');
    }
  }
}
