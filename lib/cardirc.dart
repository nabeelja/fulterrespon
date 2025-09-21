// ignore_for_file: deprecated_member_use

//import 'dart:ffi';

import 'dart:async';
//import 'dart:io';
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:getbus/database.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
//import 'package:location/location.dart';
import 'package:geolocator/geolocator.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:getbus/login.dart';
//import 'package:wakelock/wakelock.dart';
import 'dart:convert';
import 'dart:math';
//import 'package:http/http.dart' as http;
//import 'package:path/path.dart' as p;
//import 'package:sqflite/sqflite.dart';
import 'adverist.dart';
import 'getstas.dart';
import 'carlist.dart';


void main() {
  runApp(const cardircpage());
}

class cardircpage extends StatefulWidget {
  const cardircpage({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<cardircpage> {
 // LocationData? currentLocation;
//  Location lcation();
// PermissionStatus _permissionStatus = PermissionStatus.denied;
  final List<Marker> _markers = [];
 // final List<Marker> mrkdriver = [];
  //final List<LatLng> _points = [];
 final List<Polyline> _polylines = [];
  // final List<String> _listtile = [];
  int _selectedIndex = 1;
 // int dircindex=1;
  final MapController _mapController =  MapController();
  double zom=16.0;
   // Variable to store current map rotation
 // int usr_id=0;
  String  user_nam='';
  String  password='';
  // int _counter = 0;
  Timer? _timer;
 // late Timer _timer;
  //bool timerrun=false;
    String tit='';
    // ignore: non_constant_identifier_names
    int path_id=0;
      int  sta_id=0;
    int  sta_id1=0;
  String sta_nam1='';
  int chnged=0;
   int  sta_id2=0;
    String sta_nam2='';
    int  chos_sta=0;
    //int chocur=0;
    int curmarkerchos=-1;
    int strtSta=0;
    String usr_session='';
     String sesiontime='';
   // List<Map<String, dynamic>> pntinfo = [];
   // List<List<dynamic>> pntinfo = [];
    // ignore: prefer_typing_uninitialized_variables

 // var pntinfo = []; 
// var points=[];
 var segments=[]; 
  var stations=[]; 
 
//var segments;
 // double prsdistance = 0;
  //double distintionlat=0;
  //double distintionlong=0;
   Color  refshcolr=Colors.grey;
  // String  refrshtxt='تحديث البيانات';
  //final Completer<void> _moveCompleter = Completer<void>();
  
     LatLng _currentLocation=const LatLng(0,0);
   bool rqulogn=false;
     
     
    
     
      
  

  @override
  void initState() {
    super.initState();
 
  //// Add a listener to map events
  //  _mapController.mapEventStream.listen((event) {
     // if (event is MapEventRotate) {
       // message('hhghhghg');
        // Update the rotation when the map is rotated manually
       // setState(() {
       // 
      //  });
    //  }
  //  });
   
 _start();
 
//}

//}
   
  }



Future <void> gotologin() async 
{

if(usr_session=='')
{
  

      

       print('fftt3');
     var result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => loginpage(),
        settings: RouteSettings(arguments:{

         'secnum': '1',}),
      ),
    );

    print('ertghu78 '+result.toString());

    if (result != null) 
    {
       
      usr_session = result['session'];
   
    }
       

   
    else
    
    {
      // return;
       Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                      'firstcall':'t',
                       'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
      
   
    }

} 

}

 Future <void> getusrsitting(bool ismenu1 ) async { 
   print('fftt23');

    if (_timer != null && _timer!.isActive) {
  _timer!.cancel();
      }
    if (rqulogn)
    {
      
   
 
     await gotologin();

    }


     print('fftt6');
  


        if ( (tit=='' || ismenu1) )
   { 
      final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => getstaspage(),
       settings: RouteSettings(
        arguments: { 'tit':tit,
                     'secnum':'1',
                     'session': usr_session,
                     'prslat':_currentLocation.latitude,
                     'prslong':_currentLocation.longitude,
                     },
       ),
      
      
      ),
    );

       if (result != null) {
      //setState(() {
        // Assume the result is a string representing a new item
    path_id=result['path_id'];
    print('aassdd1   '+path_id.toString());
    if (path_id==-1)
    {
       print('aassdd2');
         print('aassdd3');

           rqulogn=true;
         await Databasecar.updatesetting('rqulogn',1);
        await  getusrsitting(false);

     
      
    }

     else 
          if(usr_session!='' || !rqulogn)
          {
                await performTask();
          }
       
   
      //  startTimer();
     
      }
   }

}

void _start() async { 

  print('fftt1');

   if  (_currentLocation ==const LatLng(0,0))
     {
      await  _requestPermission();

       
    }
   
    if  (_currentLocation ==const LatLng(0,0))

    {
        print('fftt2');
       Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                      'firstcall':'t',
                       'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                 
    }
     
try
{
    
   print('fftt21');

     List<Map<String, dynamic>> result1 = await Databasecar.selquery('''
  SELECT session,sesiontime,rqulogn FROM setting  ''');
  // print('fftt22       '+ result1[0]['rqulogn']);
    
     usr_session =result1[0]['session'].toString();
     sesiontime =result1[0]['sesiontime'].toString();
    rqulogn =result1[0]['rqulogn'].toString().toLowerCase() == 'true';

     
    await getusrsitting(false);

   
   // else
   
  
}
catch(e)
{
  message(e.toString());
}

}

 void startTimer()
   {
    
     // ignore: unnecessary_null_comparison
     if (_timer == null || _timer?.isActive!=true) {

         _timer= Timer(const Duration(seconds: 5), () {
   
  print('nmklpe');
     _getCurrentLocation();
                  
  });

        }

   }

 Future <void> performTask() async {


 
 
   // ignore: unnecessary_null_comparison
  
// else
     {
       print('aassdd7');
   await get_station();
      print('aassdd8      '+stations[0]['sta_nam'].toString());
        chos_sta=0;

        setState(() {
          tit=stations[0]['sta_nam'].toString();
        });
      // message('xxxx$str1');
     print('aassdd9');
        await get_segment();
         print('aassdd10');
        await sel_station();
        print('aassdd11');
         startTimer();
      // getdriverfromserver();
        // Dynamically add new item
     }// });
   
   // else
   if (tit=='')
    {
        Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                      'firstcall':'t',
                       'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
     
    }
//}
      
    }
 

  
 
 double calculateBearing(LatLng p1,LatLng p2) {
  double lat1=p1.latitude;
  double lon1=p1.longitude;
  double lat2=p2.latitude;
  double lon2=p2.longitude;
  double lat1Rad = lat1 * (pi / 180);
  double lat2Rad = lat2 * (pi / 180);
  double lonDiffRad = (lon2 - lon1) * (pi / 180);

  double y = sin(lonDiffRad) * cos(lat2Rad);
  double x = cos(lat1Rad) * sin(lat2Rad) - sin(lat1Rad) * cos(lat2Rad) * cos(lonDiffRad);

  double bearing = atan2(y, x);
  bearing = bearing * (180 / pi); // Convert to degrees
  //double angleToEastWestAxis = (bearing - 90) % 360;
  return ( bearing + 360) % 360; // Normalize to 0-360 degrees
}

 
 Future<void> _onItemTapped(int index) async {
    
      _selectedIndex = index;
   
    
      switch (index) {
      case 0:
      if (_currentLocation ==const LatLng(0,0))
      {
        await message("يجب السماح بتحديد الموقع حتى يمكن الانتقال الى قائمة الباصات ");
         Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                      'firstcall':'t',
                       'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
      
         
      }
      
       if(tit=='')
       {
       await  message("يجب تحديد الجهة التي تذهب اليها ");
         Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                      'firstcall':'t',
                       'messge':'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
      
       }
        // ignore: unnecessary_null_comparison
        if (_timer != null && _timer!.isActive) {
              _timer!.cancel();
            }


             final   result=     await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const carlistpage(),
       settings: RouteSettings(
      arguments:{ 'stalat' :stations[chos_sta]['stalat'],
                   'stalong': stations[chos_sta]['stalong'],
                   'prslat':  segments[curmarkerchos]['pline'].latitude,
                   'prslong': segments[curmarkerchos]['pline'].longitude,
                   'path_sta': segments[curmarkerchos]['path_sta'] ,
                   'tit' :tit,
                    'session': usr_session,
                }
       ),
      ),
    );


    if (result != null) {
       await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => adveristpage(),
       settings: RouteSettings(
      arguments :{ 'secnum':'1',
       'firstcall':'f',
        'messge':'',
      },
       ),
      ),
    );
        
    }
      
  _selectedIndex=1;
      
       startTimer(); 
       
      
       
          

        break;
    //  case 0:
        
     
      
       // 
      //  break;
      case 1:
      
        break;

         case 2:
            
            // ignore: unnecessary_null_comparison
            if (_timer != null && _timer!.isActive) {
              _timer!.cancel();
                }
         
          await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => adveristpage(),
       settings: RouteSettings(
      arguments:{ 'secnum': 1,
        'firstcall':'f',
           'messge':'',       
      },
       ),
      ),
    );
        startTimer();
        break;
    }
  }

  @override
  void dispose() {
    // Cancel the timer when the widget is disposed
     if (_timer != null && _timer!.isActive) {
              _timer!.cancel();
     }
  //  Wakelock.disable();
    super.dispose();
  }

  Future<void> _requestPermission() async {
   final status = await Permission.location.request();
   //setState(() {
    // _permissionStatus = status;
     if ( status== PermissionStatus.granted)
     {
      // _getCurrentLocation(); 
       Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);

     //  if  (_currentLocation ==const LatLng(0,0)  )
      // {
         _mapController.move( _currentLocation, 16.0);

      // }
       
     
       
    });
      

 
    }
     
     

     
   // });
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
                  Navigator.of(context).pop();
                },
                child: Text('اغلاق'),
              ),
            ],
          );
        },
      );
     
}

// ignore: non_constant_identifier_names
IconData get_icon(String dirc1)
{
print('icoww   '+dirc1);
  switch (dirc1) {
  case  'l': //left
    
    return Icons.arrow_left;
    
    
  case 'r':
    
    return Icons.arrow_right;

   
    case 'u':
    
     return Icons.arrow_drop_up;

   

     case 'd':
    
    return Icons.arrow_drop_down;

   default:
      return Icons.help_outline;
   
}

}

Future<void> sel_station() async {
 
 print('wwrrtt11   '+chos_sta.toString());
 
 
  //String segpthsta='';
 // String str1='';
  List<int> segpthlst;
  List<int> stapthlst;
  //String dirc='';
 int index=0;
  int path_count=0;

 _markers.clear();

  // if(segments!=null)
  _polylines.clear();
  print('wwrrtt1   '+segments.toString());
  stapthlst=jsonDecode(stations[chos_sta]['stapathset'].toString()).cast<int>();
  print('ghytuj   '+ stapthlst.toString());

  for (int i=0;i<segments.length; i++) 
  {
    segments[i]['path_sta']='';
    path_count=0;
    
 print('wwrrtte11   '+segments[i]['segpthset'].toString());
      segpthlst = jsonDecode(segments[i]['segpthset']).cast<int>(); // Convert to List<int>

      print('wwrrtt122   '+segpthlst.toString());

   for (int j=0;j<segpthlst.length;j=j+2) 
  {
   
   index=stapthlst.indexOf(segpthlst[j]);
if (index != -1) {
  
if (segpthlst[j+1]==0)
    {
        segments[i]['path_sta']=segments[i]['path_sta']+stapthlst[index].toString()+','+
        stapthlst[index+1].toString()+',';
         path_count++;
    }
    else
    {
        if (segpthlst[j+1]==stapthlst[index+1])
    {
       segments[i]['path_sta']=segments[i]['path_sta']+stapthlst[index].toString()+','+
       stapthlst[index+1].toString()+',';
         path_count++;
    }
    }
print('wwrrtt123   '+segments[i]['path_sta'].toString());
     

} 


    
  }
     segments[i]['path_count']=path_count;
  

  
 // path_stalist.clear();
  // {
    
  // }
   print('wwrrtt2   '+path_count.toString());

if (path_count>0)
  {   

 String dirc=''; 

double  mindistce=double.maxFinite;

 if ( chnged==1)

 
   {
    
    switch (segments[i]['seg_dirc'] ) {
  case  'l': //left

   dirc='r'; 
    
    
    break;
  case 'r':
    
   dirc='l';

    break;
 
    case 'u':

     dirc='d';
    
   

    break;

     case 'd':
    
    dirc='u';

    break;
}

segments[i]['seg_dirc']=dirc;

   }

 
 
segments[i]['seg_angle']= calculateBearing( segments[i]['spoint'],segments[i]['epoint']);
   LatLng p1= await  getClosestPointOnLine(segments[i]['spoint'],
     segments[i]['epoint'],_currentLocation);

  double dist=await distance(p1,_currentLocation);

   if(mindistce>dist)  
   {
      curmarkerchos=i;
      mindistce=dist;

   }  
  
   // print('ggrr  $spLat  $spLong  $epLat  $epLong');
 print('wwrrtt3s1   '+segments[i].toString());
 print('wwrrtt3s2   '+_currentLocation.toString());
   

print('wwrrtt3   '+p1.toString());
 segments[i]['pline']=p1;

 

 print('wwrrtt4   ');

    //message("5");
    
String str1= segments[i]['path_sta'].toString();
 segments[i]['path_sta']= str1.substring(0,str1.length-1);
 
 await addLine(segments[i]['spoint'],segments[i]['epoint']);
 print('wwrrtt5  ');
 await   _addMarker(p1,get_icon(segments[i]['seg_dirc']),100,Colors.blue,'',
         path_count.toString(),segments[i]['seg_angle']);
  print('wwrrtt6   ');   
     
 
 print('wwrrtt7   '+segments[curmarkerchos].toString());
  //message(curmarkerchos.toString());
 
 //  prsdistance= await distance(segments[curmarkerchos]['pline']
 //  ,_currentLocation);

  }
}

 print('wwrrtt8   '+_currentLocation.toString());
   await addposMarker(_currentLocation,Icons.location_pin,40,Colors.red,'انت هنا');

  print('wwrrtt9   ');

print('qqss    '+segments[0]['pline'].toString()+'   '+segments[1]['pline'].toString());

await changMarker(curmarkerchos,  segments[curmarkerchos]['pline'] ,
  get_icon(segments[curmarkerchos]['seg_dirc']), 100,
   Color.fromARGB(255, 54, 8, 114),'تصعد هنا',
  segments[curmarkerchos]['path_count'].toString(),segments[curmarkerchos]['seg_angle']); 

   
 print('qqss1    '+curmarkerchos.toString()+'   '+segments[curmarkerchos].toString());


}

Future<void> get_station() async {
  
   stations.clear();
    print('tyty1   '+path_id.toString());
 
    List<Map<String, dynamic>>  staqury = await Databasecar.selquery('SELECT t1.path_id,t2.sta_id as sta_id1,t2.sta_nam '
   ' as sta_nam1,t1.pathstaset1,t2.stalat as stalat1,t2.stalong as stalong1,t3.sta_id as sta_id2,t3.sta_nam as sta_nam2'
   ',t1.pathstaset2,t3.stalat  as stalat2,t3.stalong as stalong2 FROM paths t1 JOIN stations t2  ON t2.sta_id ='
   ' t1.sta1_id JOIN stations t3 ON t3.sta_id = t1.sta2_id WHERE  t1.path_id = $path_id');


 print('tyty2   '+staqury.length.toString());



  
   stations.add({
   'sta_id':staqury[0]['sta_id1'],
  'sta_nam':staqury[0]['sta_nam1'],
  'stapathset' :staqury[0]['pathstaset1'],
  'stalat' :staqury[0]['stalat1'],
  'stalong' :staqury[0]['stalong1'],
  });

   stations.add({
   'sta_id':staqury[0]['sta_id2'],
  'sta_nam':staqury[0]['sta_nam2'],
  'stapathset' :staqury[0]['pathstaset2'],
  'stalat' :staqury[0]['stalat2'],
  'stalong' :staqury[0]['stalong2'],
  
  });
  
print ('rtyuiop    '+ stations.toString());
}

Future<void> get_segment() async {

  segments.clear();
 
 print('jklh  $_currentLocation.latitude   ');
//List <dynamic> data1 = [];
// ignore: prefer_typing_uninitialized_variables

 

   //  movmap (response.statusCode.toString());
   // if (response.statusCode == 200) {
   

  
 
 List<Map<String, dynamic>> segment = await Databasecar.selquery('SELECT seg_id,spLong,spLat,epLong ,epLat,segpthset'
 ',seg_dirc from segments'); 
 print('etyu   '+segment.toString());

for (int i=0;i<segment.length; i++) 
{


segments.add({
   
  'seg_dirc':segment[i]['seg_dirc'],
  'path_count':0,
  'segpthset':segment[i]['segpthset'],
  'path_sta' :'',
  'pline' :0,
  'spoint' : LatLng(segment[i]['spLat'],segment[i]['spLong']),
  'epoint' :LatLng(segment[i]['epLat'] ,segment[i]['epLong']),
  'seg_angle':0,
  
});

print('etyu1   '+segments.toString());
  
   
  
  

}

}
 





  // Function to get current location
Future <void> _getCurrentLocation() async {
     if  (_currentLocation ==const LatLng(0,0))
     {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() async {
      _currentLocation = LatLng(position.latitude, position.longitude);
      // _mapController.move( _currentLocation, 16.0);
      //_addMarker(_currentLocation,Icons.location_pin);
     await changposMarker(0, _currentLocation,Icons.location_pin, 40,Colors.red,'انت هنا','');
       
    });
     }
    
  }

 Future<double>  distance(LatLng linep, LatLng prsp)async {
 
  const R = 6371e3; // Radius of the Earth in meters
  var phi1 = linep.latitude * pi / 180; // Convert latitude to radians
  var phi2 = prsp.latitude * pi / 180;
  var deltaPhi = (prsp.latitude - linep.latitude) * pi / 180;
  var deltaLambda = (prsp.longitude - linep.longitude) * pi / 180;

  var a = sin(deltaPhi / 2) * sin(deltaPhi / 2) +
      cos(phi1) * cos(phi2) *
      sin(deltaLambda / 2) * sin(deltaLambda / 2);
  var c = 2 * atan2(sqrt(a), sqrt(1 - a));

  var d = R * c; // Distance in meters
  return d;
}

// Function to calculate the closest point on the line from a point outside
Future<LatLng> getClosestPointOnLine(LatLng p1, LatLng p2, LatLng point) async {
print ('bbhh1555');
print ('bbhh1   '+ p1.toString()+'   '+p2.toString()+'   '+point.toString());
  double x1 = p1.longitude;
  double y1 = p1.latitude;
  double x2 = p2.longitude;
  double y2 = p2.latitude;
  double x0 = point.longitude;
  double y0 = point.latitude;

  // Calculate t, the projection factor
  double t = ((x0 - x1) * (x2 - x1) + (y0 - y1) * (y2 - y1)) /
             ((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1));

  // Clamp t to the segments1 range [0, 1] if necessary
  t = t.clamp(0.0, 1.0);

  // Calculate the closest point on the line
  double xc = x1 + t * (x2 - x1);
  double yc = y1 + t * (y2 - y1);

  return LatLng(yc, xc); // Return the closest point as a LatLng object
}

 void _onButtonPressed() {
  //  setState(() {
      // Change the map center to a new location
     // _center = LatLng(40.7128, -74.0060); // Example: New York City coordinates
   // });
  }

   Future<void> onmaptap(LatLng latlng1)   async {
// message('xxx333');
 
 if(tit =='' )
 {
    await getusrsitting(false);

  
 }

 
 else
 {

try
{

   print('wrrtta1     '+curmarkerchos.toString()+'    '+segments[curmarkerchos]['pline'].toString());
   LatLng p1;

          double dist=0.0;
         double  mindistce=double.maxFinite;
        
           await  changMarker(curmarkerchos,segments[curmarkerchos]['pline'] ,
  get_icon(segments[curmarkerchos]['seg_dirc']), 100,
  Colors.blue,'',  segments[curmarkerchos]['path_count'].toString(),segments[curmarkerchos]['seg_angle']); 
 print('wrrtta2');
//message("rrrf");
             for (int i =0; i < segments.length; i++) 
     {
      
print('wrrtta3');
     // ignore: await_only_futures
        p1=  await getClosestPointOnLine(segments[i]['spoint'], segments[i]['epoint'],latlng1);

  // message('lop');
           // addLine(_currentLocation, p1);
       // p1=LatLng(p1.latitude,p1.longitude);
   dist= await distance(p1,latlng1);

  

    if(mindistce> dist)
       {
    
      
        mindistce=dist;
     
       curmarkerchos=i;
       segments[curmarkerchos]['pline']= p1;
        
          
       }
    // message(pntinfo[i-2]['plong'].toString());
     }  
print('wrrtta4');
//message("ontap");
    await changMarker(curmarkerchos,segments[curmarkerchos]['pline'] ,
  get_icon(segments[curmarkerchos]['seg_dirc']), 100,
  Color.fromARGB(255, 54, 8, 114),'تصعد هنا',
  segments[curmarkerchos]['path_count'].toString(),segments[curmarkerchos]['seg_angle']); 
 print('wrrtta5');
 //prsdistance= await distance(segments[curmarkerchos]['pline'],_currentLocation);
 }
 catch(e)
   {
   
    message("$e  - $curmarkerchos - ${segments.length}");
   }
 
 }
   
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
        appBar: AppBar(
            
            title: //Wrap(
           // children: [ //Row(
         // children: [
           // Spacer(flex: 2), // Adds space before the title
             Text(tit,
            // style: const TextStyle(fontSize: 15),
             ),
          
        // ],
       
       // ),
              centerTitle: true,
            backgroundColor: Colors.white,
            
      leading: 
 
    IconButton(
      icon: const Icon(Icons.menu),
      onPressed: () async {
        await getusrsitting(true);
      },
    ),
   
   
 

actions: [
  Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: const Icon(Icons.swap_horiz), // Replace with your desired icon
        onPressed: () async {

          chnged=1;

              if (chos_sta==0) {
      
             
             chos_sta=1;
              }
            else
              {
           chos_sta=0;
               }
          

           
          setState(() {
          
            tit=stations[chos_sta]['sta_nam'];
          });
       await   sel_station();
        },
      ),
    ],
  ),
],


        ),
        //body:point1==const LatLng(0,0)
       

          body:
          
           _buildMap(),

           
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
        onTap: _onItemTapped,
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

   
   Widget _buildMap() {
  return Stack(
    children: [
      // FlutterMap is the base layer in the Stack
      FlutterMap(
        mapController: _mapController,
        options: MapOptions(
         // center: _currentLocation, // Initial map center
          initialZoom: zom,    // Initial zoom level

              


          onTap: (tapPosition, latlng) async {
           onmaptap(latlng);
          },

          
        ),
        children: [
          // TileLayer for map tiles
          TileLayer(
            urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png'
           // subdomains: const ['a', 'b', 'c'], // Subdomains for the tile provider
          ),

          // PolylineLayer for polylines on the map
          PolylineLayer(
            polylines: _polylines, // Assuming _polylines is defined elsewhere
          ),

          MarkerLayer(
    markers: _markers, // Assuming _markers is a list of Marker objects
  ),
        
        ],
      ),

      // Positioned button in the Stack
      Positioned(
        bottom: 20,
        right: 20,
        child: ElevatedButton(
          onPressed: _onButtonPressed, // Handler for button press
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          child: const Row(
            children: [
              Icon(Icons.location_on),
              SizedBox(width: 8), // Space between icon and text
              Text('Go to NYC'),
            ],
          ),
        ),
      ),
    ],
  );
}

 Future  <void> addLine(LatLng p1,LatLng p2) async {
    setState(() {
       _polylines.add(
      Polyline(
        points: [
         p1,
          p2,
        ],
        strokeWidth: 4.0,
        color: Colors.red,
      ),
    );
    });
  }


 Future<void> changMarker(
  int marknum,
  LatLng? point1,
  IconData shape,
  double size1,
  Color color1,
  String topText,
  String middleText,
  double seg_angle,
) async {
  // Validate marker index
  if (marknum < 0 || marknum >= _markers.length) {
    print("Error: Marker index out of bounds.");
    return;
  }

  // Retain current position if no new position is provided
 // LatLng newPoint = point1 ?? _markers[marknum].point;

  setState(() {
    _markers[marknum] =   Marker(
        point: point1!,
         width: size1 + 20, // Increase width slightly for text space
         height: size1 + 10, // Increase height slightly to fit top and middle text
        child: Transform.rotate(
          angle: seg_angle, // Rotation angle in radians
          child: GestureDetector(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Top text (label above the marker)
                Positioned(
                  top: 0, // Position above the marker
                  child: Text(
                    topText,
                    style: TextStyle(
                      color: Colors.black,
                       backgroundColor: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: false, // Prevent text wrapping
                    overflow: TextOverflow.ellipsis, // Truncate if overflow occurs
                  ),
                ),

                // Marker icon
                Icon(
                  shape,
                  size: size1, // Dynamically adjust icon size
                  color: color1, // Customize icon color
                ),

                // Middle text (label on the marker)
                Positioned(
                   top: (size1 / 3)+5,  // Position below the icon
                  child: Text(
                    middleText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  });
}




Future<void> _addMarker(
  LatLng point, IconData shape, double size1, Color color1, String topText, String middleText,double seg_angle) async {
  setState(() {
    _markers.add(
      Marker(
        point: point,
        width: size1 + 20, // Increase width slightly for text space
        height: size1 + 10, // Increase height slightly to fit top and middle text
        child: Transform.rotate(
          angle:seg_angle, // Rotation angle in radians
          child: GestureDetector(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Top text (label above the marker)
                Positioned(
                  top: 0, // Position above the marker
                  child: Text(
                    topText,
                    style: TextStyle(
                      color: Colors.black,
                      backgroundColor: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: false, // Prevent text wrapping
                    overflow: TextOverflow.ellipsis, // Truncate if overflow occurs
                  ),
                ),

                // Marker icon
                Icon(
                  shape,
                  size: size1, // Dynamically adjust icon size
                  color: color1, // Customize icon color
                ),

                // Middle text (label on the marker) - Centered within the icon
                Positioned(
                  top: (size1 / 3)+5, // Adjusted to center the text within the icon
                  child: Text(
                    middleText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  });
}



Future<void> changposMarker(
    int marknum,
    LatLng? point1,
    IconData shape,
    double size1,
    Color color1,
    String topText,
    String middleText) async {
  // Validate marker index
  if (marknum < 0 || marknum >= _markers.length) {
    print("Error: Marker index out of bounds.");
    return;
  }

  // Use current position if no new position is provided
  LatLng newPoint = point1 ?? _markers[marknum].point;

  setState(() {
    _markers[marknum] = Marker(
      point: newPoint,
      width: size1 + 20, // Increase width slightly for text space
      height: size1 -50, // Increase height slightly to fit top and middle text
      child: GestureDetector(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Top text (label above the marker)
            Positioned(
              top: -size1 - 15, // Adjust top position with more space
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8), // Background for visibility
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  topText,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                  softWrap: false,
                  overflow: TextOverflow.ellipsis, // Prevent text from spilling
                ),
              ),
            ),

            // Marker icon
            Icon(
              shape,
              size: size1,
              color: color1,
            ),

            // Middle text (optional label below or on marker)
            Positioned(
              top: size1 / 2 + 10, // Adjust to position it below the icon
              child: Text(
                middleText,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                ),
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  });
}

Future<void> addposMarker(
    LatLng point, IconData shape, double size1, Color color1, String topText) async {
  setState(() {
    _markers.add(
      Marker(
        point: point,
        width: size1 + 20, // Ensures enough width for text
        height: size1 + 40, // Increase height dynamically for text and icon
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top text (label above the marker)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                topText,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12.0, // Slightly smaller font to fit better
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                softWrap: false,
              ),
            ),

            SizedBox(height: 4), // Space between text and icon

            // Marker icon
            Icon(
              shape,
              size: size1, // Adjust icon size dynamically
              color: color1, // Customize color of the icon
            ),
          ],
        ),
      ),
    );
  });
}



 
}
