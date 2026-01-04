import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:amore_hris_android/configs/api.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/connect.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:get_storage/get_storage.dart';

class ApiProvider extends GetConnect {
  @override
  Future<void> onInit() async {
    allowAutoSignedCert = true;
    httpClient.timeout = const Duration(seconds: 300);
    httpClient.addRequestModifier((Request request) async {
      var box = GetStorage();
      var jwt = await box.read('_token');
      request.headers['Authorization'] = "Bearer $jwt";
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

      if (method == "DELETE") {
        res = await delete(SERVER + path);
      }

      if (kDebugMode) {
        print("");
        print("_____________");
        print(SERVER + path);
        print(body.toString());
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

      if (res.statusCode == 400 || res.statusCode == 401) {
        if (response['message'] == "Unauthenticated.") {
          showToast("Sesi Login Expired, Silahkan Login Kembali");
          GetStorage().remove("_token");
          Get.offAllNamed('/login');
        }
      }
      return response;
    } catch (e) {
      print(e);
      return {"success": false, "message": "Fail to connect server"};
    }
  }

  Future<Map> accessMultipart(
      {required String path,
      required FormData body,
      method = "POST",
      bool first = true}) async {
    try {
      Response? res;
      if (method == "POST") {
        log("POST");
        res =
            await post(SERVER + path, body, contentType: 'multipart/form-data');
      }

      if (method == "PUT") {
        log("PUT");
        res =
            await put(SERVER + path, body, contentType: 'multipart/form-data');
      }

      if (method == "GET") {
        log("GET");
        res = await get(SERVER + path);
      }

      if (kDebugMode) {
        print("");
        print("_____________");
        print(SERVER + path);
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
        print(res.bodyString);
        response = res.body;
      }

      response['success'] =
          res.statusCode == 200 || res.statusCode == 201 ? true : false;

      if (res.statusCode == 400 || res.statusCode == 401) {
        if (response['message'] == "Unauthenticated.") {
          showToast("Sesi Login Expired, Silahkan Login Kembali");
          GetStorage().remove("_token");
          Get.offAllNamed('/login');
        }
      }
      return response;
    } catch (e, stack) {
      print(stack);
      return {"success": false, "message": "Gagal terhubung ke server"};
    }
  }
}
