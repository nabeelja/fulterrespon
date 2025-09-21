import 'dart:async';
import 'dart:convert';
//import 'dart:io';
//import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';
//import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:getbus/database.dart';
import 'package:getbus/network_service_dio.dart';

//import 'package:sqflite/sqflite.dart';
//import 'package:http/http.dart' as http;
//import 'package:path/path.dart' as p;
import 'adverist.dart';



class getstaspage extends StatefulWidget {
  const getstaspage({super.key});

  @override
  _getstaspageState createState() => _getstaspageState();
}

class _getstaspageState extends State<getstaspage> {
 // TextEditingController _searchController = TextEditingController();
 // List _results = [];
 //late Future<List<List<dynamic>>> futureTextItems;
//  LatLng _currentLocation=const LatLng(0,0);
  List<Map<String, dynamic>> _items = [];

  int id=0;
 // String nam='';
   int id1=0;
  String nam1='';
  
  String sta_ids='';
  String tit='';
 
    int secnum=0;
 double prslat=0;
  double prslong=0;
  String segpats='';
  String session='';
  
//late Database _database;
 @override
  void initState()  {
    super.initState();
  start();

  // message("3", context);
  }

  
  Future<void> start()  async {

    await getparam(); 
 
    print('wweeq3   '+ secnum.toString());
  
   print('wweeq223  '+session.toString()+'   '+prslat.toString()+'   '+prslong.toString()+'   '+tit.toString()
   +'   '+ secnum.toString());
     sttingpaths();

  }


 
  Future<void>  getparam()   async {

    WidgetsBinding.instance.addPostFrameCallback((_) async {
    final arguments1 = ModalRoute.of(context)?.settings.arguments;
     print('wweeq1');

    if (arguments1 != null && arguments1 is Map) {
       print('wweeq2');
      final Map arguments = arguments1;
      
      session=arguments['session'];
      prslat=arguments['prslat'];
     prslong=arguments['prslong'];
      tit = arguments['tit'];
      secnum = arguments['secnum'];
     
  
       
    }

  });
  
  

  }
   Future<void>  sttingpaths()   async {
 
 print('wweeq4');
    if(tit=='')
  {
     print('wweeq5');
    await getsegments();
  }     
     // get station list
  
   print('wweeq6');  
    
     
      await filllist();
      
        print('wweeq7');


   //  return insertedData;
    
 
   
  }

   Future<String> savpaths(var paths)  async {

     print('wweeq8    '+paths);
     int path_id=0;
     // String sta_id='0';
       String pathsnotfound='';
      
     List<Map<String, dynamic>> qury;

     List<int> pthstalst;

      pthstalst = jsonDecode(paths).cast<int>(); // Convert to List<int>

   
 print('wweeq9    '+pthstalst.length.toString());
    for (int j=0;j<pthstalst.length; j=j+2) 
{
     path_id=pthstalst[j] ;
   //  sta_id=paths[j+1];
   
     
     qury = await Databasecar.selquery(
     'select  path_id from seg_path where path_id=$path_id');
    
    print('wweeq93     '+qury.toString());

    if (qury.isEmpty)
       {
        pathsnotfound=pathsnotfound+path_id.toString()+',';
        await  Databasecar.insert_seg_path(path_id);

       }
      
}
  print('wweeq91     '+pathsnotfound);
     return pathsnotfound;
   }

   Future<String> savstas(int sta_id)  async {
    print('wweeq10');
       String stasnotfound='';
     List<Map<String, dynamic>> qury;
 
     print('wweeq11');
     qury = await Databasecar.selquery(
     'select  sta_id from stations where sta_id=$sta_id');
     print('wweeq12');
    if (qury.isEmpty)
       {
        stasnotfound=stasnotfound+sta_id.toString()+',';

       }
 print('wweeq13    '+stasnotfound);
     return stasnotfound;
   }
  
void  gotoadverist(String messge)
  {
    if (secnum==2)
   {
     Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: RouteSettings(
                      arguments: {
                     'secnum':2,
                     'firstcall':'t',
                     'messge': messge,
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );

   }

   else

   {
     
     Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>adveristpage(),                            
                    
                      settings: RouteSettings(
                      arguments: {
                     'secnum':1,
                     'firstcall':'t',
                      'messge': messge,
                      },
                      ),

                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
                      

   }
   

  }

   Future<void>  getsegments()  async {

    String savthis='';
   // String messge='';
    
   
/////////////////////////////////////////////////////////////////////////////



   var result;
   print('Typesxxxx: session=${session.runtimeType}, prslat=${prslat.runtimeType}, prslong=${prslong.runtimeType}');


String uri =  'http://192.168.0.190:3000/drvsegments/getdrvseg';

 if(secnum==2)
      {
        print('wweeq52');
 
      }
      else
  {
   

     uri = 'http://192.168.0.190:3000/usrsegments/getusrseg';
  
  
  
      }

  final service = NetworkServiceDio();

   result = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: { 
     'session':session,
    'prslat':prslat,
    'prslong':prslong,
   
  },
  );
print('wweewq51   '+result.message.toString());
  switch (result.status) {
    case NetworkStatus.success:

///////////////////////////////////////////////////////////////

 

     
//////////////////////////////////////////////////////////////


      var data =result.data;

      await Databasecar.delsegmentpaths();

      for (int i=0;i<data.length; i++) 
{

 
   savthis=savthis+await savpaths(data[i]['segpthsta']);

   
          print('bbnnmm3     '+data.toString());
     var lineGeoJson =await data[i]['near_seg'];
     if (lineGeoJson is String) {
  lineGeoJson = jsonDecode(lineGeoJson); // Decode if it's a JSON string
}
     print('bbnnmm4     '+ lineGeoJson.toString());
    var coordinates = await lineGeoJson['coordinates'] as List<dynamic>;

    print('bbnnmm5');
     
   //var segdirc1=[];    //=jsonresponse['segments'] as List<Map<String, dynamic>>;
     await Databasecar.insertseg(
    
       data[i]['seg_id'],coordinates[0][0], coordinates[0][1]
        ,coordinates[1][0],coordinates[1][1],data[i]['seg_dirc'],data[i]['segpthsta']
       
    );
    // segids='$segids${data[i]['seg_id']},';
    }
    


      break;

   

        case NetworkStatus.errmsg:
        //user can not log sec driver
        print('ttrruu1');
       gotoadverist(result.message);
        break;

       
          //message from server
       

       
      
   //  movmap (response.statusCode.toString());
    
      case  NetworkStatus.needlogin:
        //session not found
        print('dddffyu');
        Navigator.pop(context, {
                'path_id': -1,
                   // ignore: collection_methods_unrelated_type
                   });
    
        break;

 
      

  }

   //////////////////////////////////////////////////////////////////


   if(savthis.length>0)
{
savthis=savthis.substring(0,savthis.length-1);

 print('bbnnmm6     '+savthis+'    '+session.toString());

uri = 'http://192.168.0.190:3000/paths/getpaths';

   result = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: { 
      'session':session.toString(),
      'paths':savthis.toString(),
  },
  );

 switch (result.status) {
  case NetworkStatus.success:
   
      savthis='';
        
   var data =result.data;
   
   for (int i=0;i<data.length; i++) 
{
 savthis=savthis+await savstas(data[i]['sta1_id']);
 savthis=savthis+await savstas(data[i]['sta2_id']);

print('ddrree1     '+data[i]['pthstaset1'].toString());

   Databasecar.insertpaths(data[i]['path_id'],data[i]['sta1_id'],data[i]['sta2_id']
   ,data[i]['pthstaset1'],data[i]['pthstaset2']);
}




    break;

     case NetworkStatus.errmsg:
     print('ttrruu2');
    gotoadverist(result.message);
        break;

 

   case NetworkStatus.needlogin:
  break;
  
 
    
  
}


if(savthis.length>0)
{
  savthis=savthis.substring(0,savthis.length-1);

   

 uri = 'http://192.168.0.190:3000/stations/getstations';

   result = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: { 
      'session' :session.toString(),
    'stations': savthis,
  },
  );

 
 switch (result.status) {
  case NetworkStatus.success:
    
     var data =result.data;
         print(data.toString());
for (int i=0;i<data.length; i++) 
{
 

   Databasecar.insertstas(data[i]['sta_id'],data[i]['sta_nam']
   ,data[i]['stalat'],data[i]['stalong']);
}

    break;

    
   
   
   case NetworkStatus.errmsg:
   print('ttrruu3');
    gotoadverist(result.message);
        break;
    
    
   case NetworkStatus.needlogin:
     // TODO: Handle this case.
    
}

   
   
}

    
      }   






/////////////////////////////////////////////////////////////////////////



    
 



   }

  

Future<void>  filllist()   async {
 

 
     
try
 {
  _items.clear();
  
     List<Map<String, dynamic>> items1 = await Databasecar.selquery(
  'SELECT t2.sta_nam || \' - \' || t3.sta_nam AS sta_nam, t1.path_id '
  'FROM paths t1 '
  'JOIN stations t2 ON t2.sta_id = t1.sta1_id '
  'JOIN stations t3 ON t3.sta_id = t1.sta2_id '
  'WHERE t1.path_id IN (SELECT path_id FROM seg_path)'
);
print ('fghjkhh '+items1.toString());
   
     setState(() {
     _items = items1;
    });
   
 }
 catch(e)
 {
  
 print("xqr e4 $e");
 }

 
    
}
  @override
  Widget build(BuildContext context) {
      // ignore: deprecated_member_use
      return WillPopScope(
      onWillPop: () async {
        // Return multiple parameters when the back button is pressed
        

                            Navigator.pop(context);
                 
                  
        return false;  // Prevent default pop behavior as we've already handled it
      },
    child:  Scaffold(
       backgroundColor:const Color.fromARGB(255, 15, 67, 109), // Set the background color to red
      appBar: AppBar(
        title: const Text('اختر جهة تذهب اليها'),
        // leading: //Row(
          //  children: [
            // const SizedBox(width: 40),

            
      ),
     body: _items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          :
        ListView.builder(
  itemCount: _items.length,
  itemBuilder: (context, index) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0), // Space between items
      decoration: BoxDecoration(
        color: Colors.white, // Background color for each item
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
        boxShadow: [ // Optional: add a shadow for depth
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: ListTile(
        title: Text(
          _items[index]['sta_nam'],
          textAlign: TextAlign.right,
        ),
        onTap: () {
          try {
           print('rrtyu   vccc');
              Navigator.pop(context, {
                'path_id': _items[index]['path_id'],
                   // ignore: collection_methods_unrelated_type
                   });
                      
      
      
          } catch (e) {
           print("xqr e5 $e");
          }
        },
      ),
    );
  },
),

       //   }
     //   },
    //  ),
       
    )
    );
  }
}