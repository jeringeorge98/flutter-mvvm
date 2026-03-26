import 'dart:io';

import 'package:mvvm/data/app_exceptions.dart';
import 'package:mvvm/data/remote/api_endpoints.dart';
import 'package:mvvm/data/remote/services/BaseApiService.dart';
import 'package:mvvm/data/remote/services/NetworkApiService.dart';

class Authrepository {
  final BaseApiServices _apiService = Networkapiservice();

  Future<dynamic> registerUser(dynamic data) async {
    try {
      final response = await _apiService.getPostApiResponse(
        ApiEndpoints.registerEndpoint,
        data,
      );
      return response;
    } on SocketException {
      throw FetchDataException("No Internet Exception");
    }
  }

  Future<dynamic> signInUser(dynamic data) async {
    try {
      final response = await _apiService.getPostApiResponse(
        ApiEndpoints.loginEndpoint,
        data,
      );
      return response;
    } on SocketException {
      throw FetchDataException("No Internet Connnection");
    }
  }
}
