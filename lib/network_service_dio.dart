//import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
//import 'dart:io';

enum NetworkStatus {
  success,
 // timeout,
 // noInternet,
 // serverError,
 // unknownError, unauthorized, 
  needlogin, errmsg, servermsg, needpay,
}

class NetworkResult {
  final NetworkStatus status;
  final dynamic data;
  final String? message;

  NetworkResult({
    required this.status,
    this.data,
    this.message,
  });
}

Future<bool> hasInternet() async {
  try {
    final response = await Dio().get('https://www.google.com');
    return response.statusCode == 200;
  } catch (_) {
    return false;
  }
}


class NetworkServiceDio {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 5),
      sendTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 5),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<NetworkResult> post(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
     var result = await Connectivity().checkConnectivity();

  // ignore: unrelated_type_equality_checks
  if(result==ConnectivityResult.none){

     return NetworkResult(
      status: NetworkStatus.errmsg,
      message: '📡 تاكد من وجود الانترنيت',
    );
  }

  
   try {
  final response = await dio.post(
    url,
    data:body, 
    options: Options(
      headers: headers,
      validateStatus: (status) => true, // 👈 Treat all responses as valid
    ),
  );

  print(response.statusCode.toString());

  switch (response.statusCode) {
    case 200:
    case 201:
      return NetworkResult(status: NetworkStatus.success, data: response.data);

         case 401: // need login
      return NetworkResult(
        status: NetworkStatus.needlogin,
        message: '',
      );
 
    case 402:
      return NetworkResult(
        status: NetworkStatus.servermsg,
        message: '🧑‍🟡  هذا الحساب مستخدم',
      );

      case 403:
      return NetworkResult(
        status: NetworkStatus.servermsg,
        message: '❌ اسم المستخدم أو كلمة المرور غير صحيحة',
      );

       case 404:
      return NetworkResult(
        status: NetworkStatus.needpay,
        message: '',
      );


       case 405://message from server

        return NetworkResult(
        status: NetworkStatus.servermsg,
        message: '📥 ${response.data['message']}',
      ); 

       case 406: //user can not log to driver sec
        
        return NetworkResult(
        status: NetworkStatus.errmsg,
        message: '',
      ); 

  
    
    default:
      return NetworkResult(
        status: NetworkStatus.errmsg,
        message: '🛠️ ارسل هذه الرسالة الى الصيانة${response.data['error']}',
      );
  }


} on DioException catch (e) {

  if (!await hasInternet()) {
     return NetworkResult(
      status: NetworkStatus.errmsg,
      message: '📡 تاكد من وجود الانترنيت',
    );

  }
   else
if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.sendTimeout ||
      e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.connectionError ||
      e.type== DioExceptionType.cancel)
       {
    return NetworkResult(
      status: NetworkStatus.errmsg,
      message: '⏰ لا يوجد اتصال بالسيرفر حاول مرة اخرى',
    ); 
  }


  /*if (e.type == DioExceptionType.unknown && e.error is SocketException) {
    return NetworkResult(
      status: NetworkStatus.errmsg,
      message: '📡 تاكد من وجود الانترنيت',
    );
  }*/
   
   else
  {
  return NetworkResult(
    status: NetworkStatus.errmsg,
    message: '🚫 ارسل هذه الرسالة الى الصيانة ${e.message}',
    
  );

  }
}


  }
}
