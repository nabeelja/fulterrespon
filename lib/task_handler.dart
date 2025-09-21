// task_handler.dart

import 'dart:async';
//import 'dart:io';

//import 'package:flutter/widgets.dart';
//import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:geolocator/geolocator.dart';
import 'package:getbus/database.dart';
import 'package:getbus/network_service_dio.dart';
import 'package:latlong2/latlong.dart';
import 'package:screen_state/screen_state.dart';
//import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
//import 'package:is_lock_screen2/is_lock_screen2.dart';

//import 'package:flutter_beep/flutter_beep.dart';
//import 'package:wakelock/wakelock.dart';

class MyTaskHandler extends TaskHandler {
  static const String incrementCountCommand = 'incrementCount';

int locked=0;
 
final _screenState = Screen();
  late StreamSubscription<ScreenStateEvent> _screenSubscription;
  String _screenStatus = "ScreenStateEvent.SCREEN_ON";
     String drv_session ='';
   
  int founderr=0;
  DateTime st_time=DateTime.now();

  


Future<void> getsecstat() async {
 

  try {
  // await _screenSubscription.cancel();
  
    _screenSubscription = _screenState.screenStateStream.listen((event) {
     
      _screenStatus=event.toString();
     /* if (event == ScreenStateEvent.SCREEN_ON) {
        _screenStatus = "Screen is ON";
      } else if (event == ScreenStateEvent.SCREEN_OFF) {
        _screenStatus = "Screen is OFF";
      } else if (event == ScreenStateEvent.SCREEN_UNLOCKED) {
        _screenStatus = "Screen Unlocked";
      }*/

      // Complete the Future when _screenStatus gets a value
   
    });

    // Wait until the Completer completes
   
  } catch (e) {
    print("Error starting screen state listener: $e");
   
  }
}


  Future<void> playBeep(int beep_typ) async {
  
   final player = AudioPlayer();

 switch (beep_typ) {
      case 1:
      //if ( _screenStatus != "Screen Unlocked" && _screenStatus != "Unknown")
     // {
     
      
      //await player.setSource(AssetSource('sounds/long_beep.mp3'));

      await player.play(AssetSource('sounds/long_beep.mp3'),
      mode: PlayerMode.lowLatency); // Low latency mode for short sounds
      await Future.delayed(Duration(milliseconds: 500)); // Allow the sound to finish
      await player.dispose(); 
    //  }
      break;

       case 2:

        await player.play(AssetSource('sounds/beep.mp3'),
      mode: PlayerMode.lowLatency); // Low latency mode for short sounds
      await Future.delayed(Duration(milliseconds: 500)); // Allow the sound to finish
      await player.dispose(); 
      break;
      

       case 3:
        await player.play(AssetSource('sounds/no_sound.mp3'),
      mode: PlayerMode.lowLatency); // Low latency mode for short sounds
      await Future.delayed(Duration(milliseconds: 500)); // Allow the sound to finish
      await player.dispose(); 
      break;

 }


       
}

 Future<LatLng > _getCurrentLocation() async {
  LatLng _location;
    
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
   
      _location = LatLng(position.latitude, position.longitude);
     // point1=_currentLocation;
     return _location;
      
     // _addMarker(_currentLocation,Icons.location_pin);
     
       
   

   
  
  }


Future<void>  checkpeep() async {
   if( _screenStatus == "ScreenStateEvent.SCREEN_OFF")
 
 {
    
    if (founderr>5)  //long_beep
 {
   int loop=0;

      while (loop<10)
      {
        loop++;
         await playBeep(1);
      }
     
   }
   else
     
    // if (beepchecked) // beep
   {
    print ('ssw4');
       await playBeep(2); // await playBeep(2);
   }

 
        
   }
  


}

Future<void>  sendloctoserver() async {

  await checkpeep();

  print('ghjuyd  '+founderr.toString());

  
   DateTime currentTime = DateTime.now();
   
   // Calculate the difference
  Duration difference = currentTime.difference(st_time);

  if(difference.inMinutes>1)
{



    LatLng driverloc;
     var result1;

  driverloc= await  _getCurrentLocation();
  
 final service = NetworkServiceDio();
 String uri =  'http://192.168.0.190:3000/setloc/setdrvloc';

  result1 = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: {
    'drvsession':drv_session,
    'drvlat':driverloc.latitude,
    'drvlong':driverloc.longitude,
   
  },
  );
 
   //  movmap (response.statusCode.toString());
  


    switch (result1.status) {
     
      

      case NetworkStatus.errmsg:

     
         FlutterForegroundTask.updateService(
      notificationTitle:'يوجد خلل في ارسال موقعك الى السيرفر ',
      notificationText:result1.message ,
    );
     
       founderr++;
       
       
        break;

         case  NetworkStatus.needlogin:
        
           FlutterForegroundTask.updateService(
      notificationTitle:'',
      notificationText:'يجب ادخال اسم المستخدم وكلمة السر مرة اخرى' ,  
     
    );

    await Databasecar.updatesetting('session','');
    founderr++;
      
      
      
        break;

   case NetworkStatus.success:

    FlutterForegroundTask.updateService(
      notificationTitle:'',
      notificationText:' موقعك يرسل الى السيرفر دون اي خلل' ,
    );
   

    st_time=DateTime.now();
    founderr=0;

break;
        

         }
     
  

  
 // }
    
}

}

Future<bool> isConnection() async {
  print('opu1');
  final List<ConnectivityResult> results = await Connectivity().checkConnectivity();
 print('opu2');
  // Check if at least one result indicates internet connection
  return results.any((result) =>
      result == ConnectivityResult.mobile || result == ConnectivityResult.wifi);
}
  // Called when the task is started.
  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
     await getsecstat();
      // Retrieve data by key
   // final drv_session  = await FlutterForegroundTask.getData(key: 'drv_session');
    //final user_nam = await FlutterForegroundTask.getData(key: 'user_nam');
     //final password = await FlutterForegroundTask.getData(key: 'password');

    
     List<Map<String, dynamic>> result1 = await Databasecar.selquery('''
  SELECT session FROM setting  ''');
    drv_session = result1[0]['session'];

    print('onStart(starter: ${starter.name})');
   
   

  }

  // Called based on the eventAction set in ForegroundTaskOptions.
  @override
   Future<void> onRepeatEvent(DateTime timestamp) async {
   
    print('onRepeatEvent '+founderr.toString());
     await sendloctoserver();
  }

  // Called when the task is destroyed.
  @override
  Future<void> onDestroy(DateTime timestamp) async {
        _screenSubscription.cancel();
    print('onDestroy');

    
  }

  // Called when data is sent using `FlutterForegroundTask.sendDataToTask`.
 

  // Called when the notification button is pressed.
  @override
  void onNotificationButtonPressed(String id) {
    print('onNotificationButtonPressed: $id');

     if (id == 'stop') {
      
      FlutterForegroundTask.stopService();
      print('Stop button pressed');
    }
  }

  // Called when the notification itself is pressed.
  @override
  void onNotificationPressed() {
    print('onNotificationPressed');
  }

  // Called when the notification itself is dismissed.
  @override
  void onNotificationDismissed() {
    print('onNotificationDismissed');
  }
  
  
}