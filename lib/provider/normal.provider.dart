import 'dart:async';
import 'dart:convert';

import 'package:amore_hris_android/configs/api.config.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get_connect/connect.dart';
import 'package:get/get_connect/http/src/request/request.dart';

class NormalProvider extends GetConnect {
  @override
  Future<void> onInit() async {
    allowAutoSignedCert = true;
    httpClient.timeout = const Duration(seconds: 320);
    httpClient.addRequestModifier((Request request) async {
      request.headers['Accept'] = "application/json";

      return request;
    });
    httpClient.addResponseModifier((request, response) {
      if (response.statusCode == 500) {
        if (kDebugMode) {
          print('Intercepted 500 Error: ${response.bodyString}');
        }
      }
      return response;
    });
  }

  Future<Map> accessApi(
      {required String path, Map? body, method = "POST"}) async {
    try {
      Response? res;
      if (method == "POST") {
        res = await post(SERVER + path, body ?? {});
      }

      if (method == "PUT") {
        res = await put(SERVER + path, body ?? {});
      }

      if (method == "GET") {
        res = await get(SERVER + path);
      }

      if (kDebugMode) {
        print("");
        print("_____________");
        print(SERVER + path);
        print(body);
        print("_____________");

        print(res!.headers);
        print(res.statusCode);
        print(res.bodyString);
        print("_____________");
        print("");
      }

      var response = {};
      if (res!.body is List) {
        response = {"data": res.body};
      } else {
        response = res.body;
      }

      response['success'] =
          res.statusCode == 200 || res.statusCode == 201 ? true : false;
      return response;
    } catch (e) {
      return {"success": false, "message": "Gagl terhubung ke server"};
    }
  }
}
