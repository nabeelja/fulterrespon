
import 'dart:async';
import 'dart:io';


import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';
//import 'package:connectivity/connectivity.dart';
//import 'package:connectivity_plus/connectivity_plus.dart';
//import 'package:connectivity/connectivity.dart';
//import 'package:flutter/services.dart';
//import 'package:sqflite/sqflite.dart';
//import 'package:path/path.dart' as p;
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:getbus/database.dart';
import 'adverist.dart';


class startpage extends StatefulWidget {
  const startpage({super.key});

  
  @override
  _MyAppState  createState() => _MyAppState();
}

class _MyAppState extends State<startpage> {

  bool istextvisible=true;
  bool  isButtonVisible=false;
  bool islogoutvisible=true;
  String session='';
   //DateTime? startTime = DateTime.now();
  //  late Timer _timer;
   
   //  String prs_typ='';
   

 
   @override
  void initState() {
    super.initState();
  //  Navigator.pushNamed(context,'/adverist');
       start();
     }

  
// Future<void> chek_internet() async {


  Future<void> start() async {

     bool netConn=false;
int i=0;
    while(!netConn)
   {
i++;
print ('rr  $i');


if (await internetconnect())
 {
  print('Connected to the internet');
   if(istextvisible  )
    {
       setState(() {
               
                  istextvisible = false;
                });

        netConn=true;        
    }

 }
 

 
   
   }

 
 // if(net_conn)
      // {
         
          await  getitemsfromserver();
          await Databasecar.updatitems(0);
          await  Checklogoutstut();

         setState(() {
         islogoutvisible;      
       isButtonVisible=true;
          });

     //  }
print('tyyuurty');

//DateTime? endTime = DateTime.now();
      
      //  Duration duration = endTime.difference(startTime!);
     

      //int dur=5-duration.inSeconds;
      //if(dur>0)
     // {
       // await Future.delayed( Duration(seconds:dur),() {});
     // }
       //  net_conn=true;
//  }

//if (mounted) {
//Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => adveristpage()),); 





}

Future<bool> internetconnect() async {
  try {
    final result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      print('Connected to the internet');
      return true;
    }
    return false;
  } on SocketException catch (_) {
    print('No internet connection');
    return false;
  }
}

Future<void> logout(String session1) async {
  try {
   
   Uri  uri = Uri.http(
  '192.168.0.190:3000', 
  '/logouts/logout',
  {
   'session':session1,
   
  }
);

final response = await http.post(uri).timeout(const Duration(seconds:5));

print('ertyty1  '+response.statusCode.toString());

         switch (response.statusCode) {
     
      case 200:
      await  Databasecar.updatesetting('session','');
        break;

        

         }
        
         

       /*  } on SocketException {
    // No internet connection
    message('تاكد من وجود الانترنيت', context);
  } on TimeoutException {
    // Server did not respond
    message('لا يوجد اتصال بالسيرفر حاول في وقت لاحق', context);
   */
  }  catch (e) {
   
  //   message('ارسل هذه الرسلة للصيانة'+e.toString(), context);
   
  }
}

Future<void> Checklogoutstut() async {

   try
    {
        List<Map<String, dynamic>> result = await Databasecar.selquery('''SELECT session  FROM setting''');
  session = result[0]['session'].toString();

 islogoutvisible=true;


 //islogoutvisible=true;
    }

    

    catch(e)
    {
message('dfghjku    '+e.toString(), context);
    }

}

 Future<void> getitemsfromserver() async {
    List <dynamic> data = [];
    try
    {

    //try{

   //await Databasecar.delitem(-1);

       List<Map<String, dynamic>> result = await Databasecar.selquery('''SELECT item_id FROM setting''');
  
String item_id = result[0]['item_id'].toString();

  
  print('dffrdd1  '+item_id.toString()); 
   
  
  final uri = Uri.http('192.168.0.190:3000',  '/items/getitems');

var response = await http.post(
  uri,
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({
    'item_id': item_id.toString(),
    
  }
   
  
),
).timeout(const Duration(seconds:5));

   
   print('ertyui  '+response.statusCode.toString());

     switch (response.statusCode) {
    case 200 :
     
   // setState(() async {
        data =jsonDecode( response.body);
    
     print('ertyui1  '+data.length.toString());
     // message(data.length.toString(), context);
   await   Databasecar.updatesetting('item_id',data[data.length-1]['item_id'].toString());// save date of data retive from server
        
        for(int i = 0; i < data.length; i++)
        {
        //  message(record['detail'].toString(), context);
       
          print('werty   '+i.toString());
  await     Databasecar.insertitem(data[i]['detail'], data[i]['imageurl'] ,data[i]['weburl'] );
        

        }
       // movmap (d1);
     break;

       case 405: //message from server
       List<Map<String, dynamic>> data1 = [];

       data1 = List<Map<String, dynamic>>.from(jsonDecode(response.body));
       String messg1=data1[0]['message'];
       message(messg1,context);
        break;
    }
    
    
 
 
 
 //   }
 
 
 

 /*        on SocketException {
    // No internet connection
    message('تاكد من وجود الانترنيت', context);
  } on TimeoutException {
    // Server did not respond
    message('لا يوجد اتصال بالسيرفر حاول في وقت لاحق', context);
   */
  }  catch (e) {
   
   //  message('ارسل هذه الرسلة للصيانة'+e.toString(), context);
   
  }    
     
   
  
 }

 


@override
  Widget build(BuildContext context) {

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        // Exit the app when the back button is pressed
        exit(0); // This will close the app
// Prevents the default behavior of closing the screen
      },
    child:  Scaffold(
  appBar: AppBar(
  automaticallyImplyLeading: false,
  actions: [
  Visibility(
    visible: islogoutvisible, // Control visibility here
    child: Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: SizedBox(
        height: 50, // Ensures it fits inside AppBar
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () async {
                await logout(session);
                session = '';
                setState(() {});
              },
              child: const Icon(Icons.logout, size: 25, color: Colors.black),
            ),
            const SizedBox(height: 4),
            const Text(
              'تسجيل الخروج',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    ),
  ),
],
),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo6.png', // Replace with your image path
              width: 200,
              height: 200,
            ),
          SizedBox(height: 5),
           Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20.0),
  child: Text(
    '🌟 وين الكية 🌟\n'
    'تطبيق ذكي يرشدك إلى كيات القطاع الخاص المكيفة\n'
    'والحافلات الحكومية المكيفة الموجودة حالياً على الطريق',
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Color(0xFF006699),
      height: 1.3,
      fontFamily: 'Cairo', // You can include this font in pubspec.yaml for Arabic styling
    ),
  ),
),

           SizedBox(height:20),

       Visibility( 
  visible: istextvisible,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Add your text here
      Text(
        'تأكد من وجود الاتصال بالانترنيت ', // Text to be displayed
        style: TextStyle(fontSize: 16, color: Colors.black),
      ),

      
     
    ],
      
      

  ),
),

SizedBox(height: 5),

         Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // First Button with Visibility
            Visibility(
              visible: isButtonVisible,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: const RouteSettings(
                      arguments: {
                     'secnum': 1,
                     'firstcall':'t',
                     'messge' :'',
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                 
                },
                child: Text('راكب', style: TextStyle(fontSize: 20,color: Colors.black,
                fontWeight: FontWeight.bold,)),
              ),
            ),
            SizedBox(width: 50), // Space between buttons

            // Second Button with Visibility
            Visibility(
              visible:isButtonVisible,
              child: ElevatedButton(
                onPressed: () {
                     Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                     settings: const RouteSettings(
                      arguments: {
                     'secnum': 2,
                     'firstcall':'t',
                     'messge':'',
                      },
                      ),
                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                
                },
                child: Text('سائق', style: TextStyle(fontSize: 20,color: Colors.black,
                fontWeight: FontWeight.bold,)),
              ),
            ),
          ],
        ),



          ],
        ),
      ),
    ),
    );
  }

  }
  void message(String txt,BuildContext context2)  {
      showDialog(
        context: context2,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(txt),
           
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
 
 void validateUrl(String url,BuildContext context1) async {
 //  var connectivityResult = await Connectivity().checkConnectivity();
  //  if (connectivityResult == ConnectivityResult.none) {
   // message(url, context1);
    //}
    //else
    //{
     // message(url, context1);
      // ignore: deprecated_member_use
      launch(url);
   // }
 }



//}