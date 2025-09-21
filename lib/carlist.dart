// ignore_for_file: deprecated_member_use

//import 'dart:ffi';

import 'dart:async';
//import 'dart:convert';
//import 'dart:io';
import 'dart:math';
//import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:getbus/adverist.dart';
import 'package:getbus/network_service_dio.dart';
//import 'package:permission_handler/permission_handler.dart';
//import 'package:flutter_map/flutter_map.dart';
//import 'package:latlong2/latlong.dart';
//import 'package:location/location.dart';
//import 'package:geolocator/geolocator.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';
//import 'package:wakelock/wakelock.dart';
//import 'dart:convert';

//import 'package:http/http.dart' as http;
//import 'adverist.dart';

void main() {
  runApp(const carlistpage());
}

class carlistpage extends StatefulWidget {
  const carlistpage({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<carlistpage> {
 // LocationData? currentLocation;
//  Location location = Location();
// PermissionStatus _permissionStatus = PermissionStatus.denied;
   final List<Map<String, dynamic>>  _listtile = [];
  int _selectedIndex = 0;
  int dircindex=1;
 // 
  double zom=16.0;
  // int _counter = 0;
//  
  bool _isLoading = true; // Set this to false when data is loaded
 //double distintionlat=0;
 //double distintionlong=0;
 double prslat=0;
 double prslong=0;
 double stalat=0;
 double stalong=0;
 
 String path_sta='';
 
 String car_sum='';
    String tit='';
     Color  refshcolr=Colors.grey;
     String  refrshtxt='تحديث البيانات';
      String usr_session='';

    // ignore: non_constant_identifier_names
   
  //final Completer<void> _moveCompleter = Completer<void>();
  
   //  LatLng enter_loc =const LatLng(0,0); // Default location
   //  LatLng point1=const LatLng(0,0);
  

  @override
  void initState() {
    super.initState();
       _startTimer();
 
  }


Future <void> getparamter() async {

   
try
{
   WidgetsBinding.instance.addPostFrameCallback((_) {
  final arguments1 = ModalRoute.of(context)?.settings.arguments;

  if (arguments1 != null && arguments1 is Map) {
    final Map arguments = arguments1;

    stalat = arguments['stalat']; // Removed extra space in key
    stalong = arguments['stalong']; // Removed extra space in key
    prslat = arguments['prslat'];
    prslong = arguments['prslong'];
    path_sta = arguments['path_sta'];
    usr_session=arguments['session'];
    setState(() {
      tit = arguments['tit'];
    });

    print('cccvvv1     ${stalat.toString()}');
    print('cccvvv2     ${stalong.toString()}');
    print('cccvvv3     ${prslat.toString()}');
    print('cccvvv4     ${prslong.toString()}');
    print('cccvvv5     ${path_sta.toString()}');
    print('cccvvv6     ${tit.toString()}');
    print('cccvvv7     ${ usr_session.toString()}');
  }
});

  
    
    

   //   getLocation();
    // Start the timer when the widget is initialized
  //Wakelock.enable();
}

catch(e)
{
  message("$e  3");
}


}

 void _startTimer() async {

  await getparamter();

 await  getdrvinfofromserver();

  setState(() {
                 _isLoading =false; 
                });
 
 
  }
  
 
  
 void _onItemTapped(int index) {

  

 }

 void _onpagechange(int index) {
  
      _selectedIndex = index;
   
    
      switch (index) {
     
      case 0:
        
     
      
       // 
        break;
      case 1:
      // Navigator.pushNamed(context, '/cardirc');
       
        // Navigator.pushNamed(context,'/carlist', arguments:_currentLocation, );
           Navigator.pop(context);
         //Navigator.pushNamed(context,'/cardirc', arguments:_currentLocation, );  
        break;

         case 2:
        // Navigate to the third page
        //Navigator.popUntil(context, ModalRoute.withName('/adversit'));
        //Navigator.pushReplacementNamed(context,'/adverist');
       
                   
        Navigator.pop(context, {
                   'sec_num' :'1',
                  
                });
        break;
    }
  }

  @override
  void dispose() {
    // Cancel the timer when the widget is disposed
    
   //  _timer.cancel();
   // Wakelock.disable();
    super.dispose();
  }

 void message (String rr)  {
  
   showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(rr),
           
            actions: <Widget>[
              TextButton(
                onPressed: () {
                 Navigator.of(context).pop();
                },
                child: Text('اغلاق'),
              ),
            ],
          );
        },
      );
     
}

Future<void> getdrvinfofromserver() async {
 _isLoading = true; // Set this to false when data is loaded
  List <dynamic> data = [];



 var result1;

print ('ffggg1 ');
  final service = NetworkServiceDio();
 String uri =  'http://192.168.0.190:3000/driver/getdriver';

  result1 = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: {
    'sta_lat':stalat.toString(),
    'sta_long':stalong.toString(),
    'prslat':prslat.toString(),
    'prslong':prslong.toString(),
    'path_sta':path_sta,
     'session': usr_session,
   
   
  },
  );
 
   //  movmap (response.statusCode.toString());
  
print('ffggg2  ${result1.message ?? 'No message'}');

print('ffggg3  ${result1.status ?? 'No result'}');


    switch (result1.status) {
     
      

        case NetworkStatus.servermsg:

   
             message(result1.message);
       
        break;

      case NetworkStatus.errmsg:

   
             message(result1.message);
       
        break;

         case  NetworkStatus.needlogin:
        
           Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: RouteSettings(
                      arguments: {
                       'secnum':1,
                     'firstcall':'t',
                     'messge':result1.message,
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );

      
      
      
        break;

   case NetworkStatus.success:

 
   data = List<Map<String, dynamic>>.from(result1.data);

  print('gghjhh  '+data.toString());
    

      
          
      if (data.isEmpty)

      {
          message('❌🚘 لايوجد كيات على هذا المسار في الوقت الحاضر');

        return;
      }

      
          blistview(data);
      
        

    

break;
        

         }
     
   
  }

  Future<double>  distance(double lat1, double lon1, double lat2, double lon2)async {
  const R = 6371e3; // Radius of the Earth in meters
  var phi1 = lat1 * pi / 180; // Convert latitude to radians
  var phi2 = lat2 * pi / 180;
  var deltaPhi = (lat2 - lat1) * pi / 180;
  var deltaLambda = (lon2 - lon1) * pi / 180;

  var a = sin(deltaPhi / 2) * sin(deltaPhi / 2) +
      cos(phi1) * cos(phi2) *
      sin(deltaLambda / 2) * sin(deltaLambda / 2);
  var c = 2 * atan2(sqrt(a), sqrt(1 - a));

  var d = R * c; // Distance in meters
  return d/1000;
}


String convertDistanceToTime (  double distanceInMeters){
 
   // Default average speed{} 
  // distanceInMeters=60000;
   print('ertyuk '+distanceInMeters.toString());

  double speedInKmph = 50;
  if (distanceInMeters <= 0 || speedInKmph <= 0) return "00:00";

  // Convert speed to meters per second
  double speedMetersPerSecond = (speedInKmph * 1000) / 3600;

  // Total seconds needed to travel the distance
  double timeInSeconds = distanceInMeters / speedMetersPerSecond;

  // Convert to hours and minutes
  int hours = timeInSeconds ~/ 3600;
  int minutes = ((timeInSeconds % 3600) / 60).round();

  return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}";
}


Future<void> blistview(List <dynamic> data1) async {
try
{



 
_listtile.clear();
        // movmap();
       // LatLng ploc;
       car_sum='0';
       if(data1.isNotEmpty)
       {
          car_sum= data1[0]['car_sum'].toString();
       }
      
          
         print('sdfcvb  '+data1.length.toString());
        for(int i=0;i<data1.length; i++)
        {
         // message("1");
          
         
        // String reachtime=convertDoubleToTime(data1[i]['drv_dis']);
        // message('2');
           // ploc=LatLng(double.parse(record['latitude']),double.parse(record['longitude']));
        //   setState(() {
              if(data1[i]['ctype']==0)
         {
          
            _listtile.add({'reachtime':convertDistanceToTime(data1[i]['drv_dis']),'drvnam':data1[i]['drv_nam'].toString(),'color':
            Color.fromRGBO(4, 71, 126, 1),
            'carnum':data1[i]['car_num'].toString()});
          
         }
           else
           {
               _listtile.add({'reachtime':convertDistanceToTime(data1[i]['drv_dis']),'drvnam':data1[i]['drv_nam'].toString(),
               'color':Colors.red,
               'carnum':data1[i]['car_num'].toString()});
          

            //  message('3'); 

         
           }

          //  });

          //d1='$d1,${record['driv_id']},${record['latitude']},${record['longitude']}:';  
          //+','${record['']}+','${record['']};
        }
           // message('_listtile.length'+ '   ' + _listtile.length.toString());
           


}
catch(e)
{
  message("$e    2");
}
   setState(() {
           car_sum;
             _listtile;

              });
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
      home: Scaffold(
       backgroundColor:const Color.fromARGB(255, 15, 67, 109), 
        appBar: AppBar(
             title:// Row(
         // children: [
          //  Spacer(flex: 2), // Adds space before the title
             Text(tit),
           // Spacer(flex: 3), // Adds space after the title
        //  ],
       // ),
              centerTitle: true,
            backgroundColor: Colors.white,

             leading:
    IconButton(
      icon: const Icon(Icons.menu),
      onPressed: () {
        // Add your menu functionality here
      },
    ),

 actions: [
  Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: 80, // Adjust this height to ensure enough space
        child: Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: Icon(
                Icons.refresh,
                color: refshcolr,
              ),
              onPressed: () async {
                setState(() {
                  refshcolr = Colors.red;
                  refrshtxt = 'جاري التحديث...';
                });
                await getdrvinfofromserver();
                 _isLoading =false; 
                setState(() {
                  refshcolr = Colors.grey;
                  refrshtxt='تحديث البيانات';
                });
              },
            ),
            Positioned(
              bottom:-1, // Position text closer to the bottom if needed
              child: Text(
                refrshtxt,
                style: const TextStyle(fontSize: 10, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    ],
  ),
],



       
        ),
        //body:point1==const LatLng(0,0)
       

          body:
          
           _builview(),
          
             // If _isLoggedIn is true, display LoggedInWidget
              // If _isLoggedIn is
        // 
         // ? 
        // : Center(
           //   child: Text('Location permission denied.'),
          // ),
        
        bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
         selectedItemColor: Colors.red, // Color of selected icon
        unselectedItemColor: Colors.grey, // Color of unselected icon
        onTap: _onpagechange,
        items:const [
          
         
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: '',
             tooltip: ' الباصات قائمة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
           label: '',
            tooltip: ' الباصات خارطة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '',
            tooltip: 'الصفحة الرئيسية',
          ),
        ],
      
    ),
      ),
    );
  }

 

Widget _builview() {
  return Stack(
    children: [
      Column(
        children: [
          // Label Above ListView
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: EdgeInsets.all(5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    car_sum.toString(),
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '    عدد الكيات الموجودة حاليا  ',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                ListView.builder(
                  itemCount: _listtile.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        leading: const Icon(
                          Icons.chevron_left,
                          color: Color.fromARGB(49, 26, 2, 58),
                        ),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Text(
                                    _listtile[index]['reachtime'],
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.0),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  _listtile[index]['carnum'],
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 36, 8, 8),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 4.0),
                            Icon(
                              Icons.circle,
                              color: _listtile[index]['color'],
                              size: 10.0,
                            ),
                          ],
                        ),
                        onTap: () => _onItemTapped(index),
                      ),
                    );
                  },
                ),
                if (_isLoading)
                  Center(
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}


   
   

 
}
