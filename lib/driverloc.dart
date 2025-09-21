import 'dart:async';
import 'dart:io';
//import 'dart:convert';
//import 'dart:io';
//import 'dart:io';
//import 'dart:isolate';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
//import 'package:getbus/chngpasword.dart';
import 'package:getbus/getstas.dart';
import 'package:getbus/login.dart';
//import 'package:path/path.dart';
//import 'package:flutter_application_1/main.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:getbus/network_service_dio.dart';
//import 'package:getbus/network_service_dio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:getbus/database.dart';
import 'package:geolocator/geolocator.dart';
//import 'package:sqflite/sqflite.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:screen_state/screen_state.dart';
//import 'package:http/http.dart' as http;
//import 'package:wakelock/wakelock.dart';
//import 'dart:convert';
//import 'package:flutter_beep/flutter_beep.dart';



import 'adverist.dart';
import 'task_handler.dart';  // Import the task handler class


//void main() {
  //runApp(const drivlocpage());
//}
@pragma('vm:entry-point')
void startCallback() {
  print("ghtyr1234");
  FlutterForegroundTask.setTaskHandler(MyTaskHandler());
  print("TaskHandler is set.");
}




class driverlocpage extends StatefulWidget {
  const driverlocpage({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<driverlocpage>  {
 // LocationData? currentLocation;
//  Location location = Location();
 //PermissionStatus _permissionStatus = PermissionStatus.denied;
 // final List<Marker> _markers = [];
  int _selectedIndex = 1;
  final MapController _mapController =  MapController();
  double zom=16.0;
  // int _counter = 0;
  //Timer? _timer;
 // bool  timerrun=false;
  String tit='';
  int i=0;
  int cont1=0;
  List <dynamic> data = [];
  //int dircindex=0;
  
  //final Completer<void> _moveCompleter = Completer<void>();
 // LatLng _currentLocation=const LatLng(11.361836600000004, 22.415623000000004);
   LatLng _currentLocation=const LatLng(0,0);
  String  user_nam='';
  String  password='';
  int  path_id=0;
   int sta_id=0;
   int sta_id1=0;
   String sta_nam1='';
    int sta_id2=0;
    String sta_nam2='';
    int chos_sta=0;
    String drv_session='';
    var stations=[];
 //    Position? _lastPosition;
  StreamSubscription<Position>? _positionStream; 
      String _screenStatus = "ScreenStateEvent.SCREEN_ON";
     final _screenState = Screen();
  late StreamSubscription<ScreenStateEvent> _screenSubscription;
    int founderr=0;
  DateTime st_time=DateTime.now();
  

  @override
  void initState()  {

    super.initState();
   //  WidgetsBinding.instance.addObserver(this);
    start();
   
  }

   Future<void> start() async {



     //await  _checkPermissions();

  try {
  //await _screenSubscription.cancel();
  
      _screenSubscription = _screenState.screenStateStream.listen((event) {

      
        _screenStatus=event.toString();

       
    });

    // Wait until the Completer completes
   
  } catch (e) {
    print("Error starting screen state listener: $e");
   
  }


   // WidgetsBinding.instance.addObserver(this);
    
   // await  _initPermissions();
    //await _startTracking();
   if (Platform.isAndroid)
      
      {


       await  _initService();
       await _startService();
      }     
  
 
  
     else

      {
         _startLocationUpdates();
      }



   
     
         return;
  try {


      List<Map<String, dynamic>> result = await Databasecar.selquery('''SELECT session  FROM setting''');
 drv_session = result[0]['session'].toString();

 print('cfdgrty  '+result[0].toString());


if( drv_session=='')
{
  await gotologinpage(); 
}

 //drv_session= 'c07bb874-c83f-4cf7-b8cd-09ebb82cdf50';
 print('dfghytr  '+drv_session);
   
 await _requestPermission();
      _getCurrentLocation();
      _selectedIndex = 1;
    

    if( drv_session != '') 
    print('ghjuy  '+tit);
    if (tit == '' ) {
      print('ghjuy1');
    await getdriversetting();
     print('ghjuy2');
    //  _getCurrentLocation();
      _selectedIndex = 1;
    } 
    
   
    

  //  _getCurrentLocation();
  
  } catch (e) {
    message(e.toString());
  }
}


Future<void> gotologinpage() async
{

    drv_session='';
    await  Databasecar.updatesetting('session','');
//{
    var result1 = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => loginpage(),
        settings: RouteSettings(arguments: { 'secnum': '2'}),
      ),
    );

    if (result1 == null) {
         Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                       'secnum':2,
                     'firstcall':'t',
                     'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
    

    }
      drv_session = result1['session'];
        await  Databasecar.updatesetting('session',result1['session']);
   
//  }   


}
   

//  @override
//void didChangeAppLifecycleState(AppLifecycleState state) async {
  
//}
   
      
   
  Future<void> getdriversetting() async {

    print('ffggtt1  '+_currentLocation.toString());

await FlutterForegroundTask.stopService();
     final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => getstaspage(),
       settings: RouteSettings(
            arguments: { 'tit':tit,
                     'secnum':2,
                     'prslat':_currentLocation.latitude,
                     'prslong':_currentLocation.longitude,
                     'session':drv_session,
                     },
       ),
      ),
    );

      if (result != null) {
        
        path_id = result['path_id'];
        print('ghggggg '+path_id.toString());

        if(path_id>0)
        {
        await get_station();
        print('tyuiop ');
      
       
           setState(() {
          
            tit=stations[chos_sta]['sta_nam'].toString();
          });
          print('tyuiop1 ');
           await set_station();
  print('tyuiop2 ');
            await _initializeLocationService();
         print('tyuiop3 '); 


      }
     else
     {
      await  gotologinpage();
     }

      }
 

  }



  
   Future<void> get_station() async {
  
   stations.clear();
     chos_sta=0;
print('bhbhbh  ');
    List<Map<String, dynamic>>  staqury = await Databasecar.selquery('SELECT t1.path_id,t2.sta_id as sta_id1,t2.sta_nam '
   ' as sta_nam1, t2.stalat as stalat1,t2.stalong as stalong1,t3.sta_id as sta_id2,t3.sta_nam as sta_nam2,t3.stalat '
   'as stalat2,t3.stalong as stalong2 FROM paths t1 JOIN stations t2  ON t2.sta_id = t1.sta1_id JOIN stations t3 ON '
   't3.sta_id = t1.sta2_id WHERE  t1.path_id = $path_id');
  
   stations.add({
   'sta_id':staqury[0]['sta_id1'],
  'sta_nam':staqury[0]['sta_nam1'],
  
  });

   stations.add({
   'sta_id':staqury[0]['sta_id2'],
  'sta_nam':staqury[0]['sta_nam2'],
  
  });
  
print('bhbhbh  '+ stations.toString());

 print('ewrtyuiop   '+stations[chos_sta]['sta_nam'].toString());
          
            
         
}

    
   

 
//Future<void> _requestPermissions() async {
    // Android 13+, you need to allow notification permission to display foreground service notification.
    //
    // iOS: If you need notification, ask for permission.
   // final NotificationPermission notificationPermission =
       // await FlutterForegroundTask.checkNotificationPermission();
   // if (notificationPermission != NotificationPermission.granted) {
    //  await FlutterForegroundTask.requestNotificationPermission();
   // }

   // if (Platform.isAndroid) {
      // Android 12+, there are restrictions on starting a foreground service.
      //
      // To restart the service on device reboot or unexpected problem, you need to allow below permission.
     // if (!await FlutterForegroundTask.isIgnoringBatteryOptimizations) {
        // This function requires `android.permission.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` permission.
       // await FlutterForegroundTask.requestIgnoreBatteryOptimization();
    //  }

      // Use this utility only if you provide services that require long-term survival,
      // such as exact alarm service, healthcare service, or Bluetooth communication.
      //
      // This utility requires the "android.permission.SCHEDULE_EXACT_ALARM" permission.
      // Using this permission may make app distribution difficult due to Google policy.
     
  //  }
 // }

 
   
  Future<void> _initService() async {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'foreground_service',
        channelName: 'Foreground Service Notification',
        channelDescription:
            'This notification appears when the foreground service is running.',
    channelImportance : NotificationChannelImportance.MAX,
        priority : NotificationPriority.MAX,
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(10000),
        autoRunOnBoot: true,
       // autoRunOnMyPackageReplaced: true,
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
  }

  Future<void> _startService() async {

       
   
      FlutterForegroundTask.startService(
        
        serviceId: 256,
        notificationTitle: 'Foreground Service is running',
        notificationText: 'Tap to return to the app',
        
        notificationIcon: null,
        
        notificationButtons: [
          const NotificationButton(id: 'stop', text: 'اغلاق'),
        ],

        
       
        callback: startCallback,
      );

      // Pass data to the task
    // Save data using key-value pairs
  
         
 // await FlutterForegroundTask.saveData(key: 'drv_id', value: drv_id);
 // await FlutterForegroundTask.saveData(key: 'user_nam', value:user_nam);
 // await FlutterForegroundTask.saveData(key: 'password', value:password);
       
   

    
   
  }

  //Future<ServiceRequestResult> _stopService() {
   // return FlutterForegroundTask.stopService();
 // }



Future<void> _initializeLocationService() async {
  try {
    

    
      if  ( _currentLocation==const LatLng(0,0) ||   (tit == '' ))
    {

       Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum':2,
                     'firstcall':'t',
                     'messge':'',
                     
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                 
    }
   


     else
     {  

       
   
      while (!await FlutterForegroundTask.isRunningService) {
         await  _initService();
         await _startService();
        }
  
      //  _startTimer();
  //  await _initializeForegroundTask();
 // FlutterForegroundTask.setTaskHandler(LocationTaskHandler());

 


   // LocationTaskHandler.onStart();
  // FlutterForegroundTask.setTaskHandler(MyTaskHandler());
   
     }

   
  } catch (e) {
    print("xqr e6 $e");
  }
}

 Future<void> _checkPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    if (permission == LocationPermission.deniedForever) return;

    if (Platform.isIOS && permission != LocationPermission.always) {
      permission = await Geolocator.requestPermission();
    }

   // _startLocationUpdates();
  }



 void _startLocationUpdates() {
    _positionStream?.cancel();
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 10,
      ),
    ).listen((Position position) async {
      
     await sendloctoserver();
    });
  }



     void requestBatteryOptimizationExemption() async {
      print('p1');
  if (await FlutterForegroundTask.canDrawOverlays) {
     print('p2');
    final androidInfo = await DeviceInfoPlugin().androidInfo;
   bool isBatteryOptimized =
        await FlutterForegroundTask.isIgnoringBatteryOptimizations;
    if (!isBatteryOptimized && androidInfo.version.sdkInt >= 23) {
       print('p3');
      await FlutterForegroundTask.requestIgnoreBatteryOptimization();
       print('p4');
    }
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

 

  // Start background location updates
 Future<void>  sendloctoserver() async {
  cont1++;
tit=cont1.toString();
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


 Future<void> _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
      // FlutterBeep.beep();
    });
      switch (index) {
      /*case 0:
        
         //     if (_timer != null && _timer!.isActive) {
           //   _timer!.cancel();
   //  }

          
                 
        await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChangePassword(),
       settings: RouteSettings(
      arguments: 0,
       ),
      ),
    );
 _getCurrentLocation();
   _selectedIndex =1;
   // _startTimer();


        break;
          */

      
    
         case 0:
        
             //    if (_timer != null && _timer!.isActive) {
            //  _timer!.cancel();
     //}
                 
       
       Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                       'secnum':2,
                     'firstcall':'t',
                     'messge':'',
                     
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                 

    
   // _startTimer();


        break;
    }
  }

   void _stopLocationUpdates() {
    _positionStream?.cancel();
    _positionStream = null;
  }

   @override
  void dispose() {
  // WidgetsBinding.instance.removeObserver(this);
      _screenSubscription.cancel();
    _stopLocationUpdates();
    if (Platform.isAndroid) {
      FlutterForegroundTask.stopService();
    }
    super.dispose();
  }

  Future<bool> _requestPermission() async {
   final status = await Permission.location.request();
  bool grnt=false;
     //_permissionStatus = status;
     if ( status== PermissionStatus.granted)
     {
    // message("1");
     //  Future.delayed(const Duration(seconds: 10), () {
     // setState(() {
   await  _getCurrentLocation();
     grnt=true;
    //  });
   // });
    
    }
    return grnt;
     
     
    //});
 }

Future<void> set_station() async {

     var result1;


  final service = NetworkServiceDio();
 String uri =  'http://192.168.0.190:3000/setdriver/setdrvpthsta';

  result1 = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: {
     'session' :drv_session.toString(),
    'path_id':path_id.toString(),
    'sta_id':stations[chos_sta]['sta_id'].toString(),
   
   
  },
  );
 
   //  movmap (response.statusCode.toString());
  


    switch (result1.status) {
     
      

      case NetworkStatus.errmsg:

 Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: RouteSettings(
                      arguments: {
                       'secnum':2,
                     'firstcall':'t',
                     'messge':result1.message,
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
   

       
        break;

         case  NetworkStatus.needlogin:
        
           await gotologinpage();
      
      
      
        break;

   case NetworkStatus.success:

    

break;
        

         }
     
  

 

 
}

Future<void> message (String rr) async {
  
   showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(rr),
           
            actions: <Widget>[
              TextButton(
                onPressed: () {
                //  Navigator.of(context).pop();
                },
                child: Text('اغلاق'),
              ),
            ],
          );
        },
      );
       
}



  // Function to get current location
  Future<LatLng> _getCurrentLocation() async {
      print('ryuxxx$i');
//LatLng _location;
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
     // point1=_currentLocation;
       _mapController.move(_currentLocation, 16.0);
     // _addMarker(_currentLocation,Icons.location_pin);
     
      
   });
 return  _currentLocation;
   
    // sendloctoserver(_currentLocation);
  }


//Future<void> getLocation() async {
  //  try {
    // var loc =  location.getLocation();
     // setState(() {
       // currentLocation = loc as LocationData?;
    //  });
   // }
    // catch (e) 
   // {
     // print("Failed to get current location: $e");
    // return;
   // }
 // }
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     // navigatorObservers: [MyNavigatorObserver()],
      home: Scaffold(
        appBar: AppBar(
             title:// Row(
        //  children: [
          //  Spacer(flex: 2), // Adds space before the title
            Text(tit),
            centerTitle: true,
         //   Spacer(flex: 3), // Adds space after the title
         // ],
      //  ),
            
            backgroundColor: Colors.white,
           leading: //Row(
          // mainAxisSize: MainAxisSize.min,
           // children: [
            // const SizedBox(width: 40),

              IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () async {
                    
                    getdriversetting();
                    },
              ),
            //

            
              
              
                  
                //const SizedBox(width: 100),
           // ],
         // ),
       // ),
         
        actions: [
          
         
        // const SizedBox(width: 30),

          IconButton(

             icon:const Icon(Icons.swap_horiz,
                    color: Colors.grey,
                      size:25 ),
            onPressed: ()  async {

              if (chos_sta == 0) {
             chos_sta=1;
            } else {
              
              chos_sta = 0;
            }
          setState(() {
          
            tit=stations[chos_sta]['sta_nam'];
          });
        await set_station();             
              
          },
          ),
          


         
        ],
       
        ),
       
       

          body:// _permissionStatus == PermissionStatus.granted
         // ? 
           _buildMap(),
          
           
        bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
         selectedItemColor: Colors.red, // Color of selected icon
        unselectedItemColor: Colors.grey, // Color of unselected icon
        onTap: _onItemTapped,
        items: [
          
        
          BottomNavigationBarItem(
            icon: Icon(Icons.lock_reset),
            label: 'تغير',
            tooltip: 'تغير كلمة السر',
          ),

           BottomNavigationBarItem(
            icon: Icon(Icons.map),
           label:'الخارطة',
            tooltip: 'الخارطة',
          ),
        
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
            tooltip: 'الصفحة الرئيسية',
          ),
        ],
      
    ),
      ),
    );
  }

   Widget _buildMap() {
    
      return FlutterMap(
          
          mapController: _mapController,
          options: MapOptions(
            // ignore: duplicate_ignore
            // ignore: deprecated_member_use
            
            initialCenter:_currentLocation, // Initial map center
            initialZoom: zom, // Initial zoom level
            // onTap: (TapPosition, LatLng) {
             //  movmap();
            // } 
            

            // onPositionChanged: (MapPosition pos, bool hasGesture) {
         // onPr: {
           // setState(() {
             
           // });
         // },
           
          ),
     children: [
         TileLayer(
            //TileLayerWidget(
            //  options: TileLayerOptions(
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                //subdomains: const ['a', 'b', 'c'], // Subdomains for the tile provider
            //  ),
            //),
          //  MarkerLayerWidget(
          //    options: MarkerLayerOptions(
           //    markers: _markers,
           //   ),
          //  ),
          ),
MarkerLayer(markers: [ Marker(
          width: 40.0,
          height: 40.0,
          point: _currentLocation,
         // child: Row(
         // children: [
                 
          child:  IconButton(
            onPressed: () {
            // str= 'hhh';
            },
            icon:  Icon(Icons.location_pin,
              color: Colors.red,
              size: 40.0,
            )
              
            
          ),
          
         // ]
         // )
        ),
]
)
          

          ],
          
        );

        


   }

   

  
}
