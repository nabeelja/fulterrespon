
//import 'dart:js';

//import 'dart:ui';

import 'dart:async';
import 'dart:io';


import 'package:flutter/material.dart';
import 'package:getbus/cardirc.dart';
import 'package:getbus/coninfo.dart';
import 'package:getbus/database.dart';
import 'package:getbus/start.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';
//import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:connectivity_plus/connectivity_plus.dart';
//import 'package:connectivity/connectivity.dart';
import 'package:flutter/services.dart';
//import 'package:sqflite/sqflite.dart';
import 'driverloc.dart';
//import 'package:path/path.dart' as p;
//import 'dart:convert';
//import 'package:http/http.dart' as http;





class adveristApp extends StatelessWidget {
  const adveristApp({super.key});

   

  @override
  Widget build(BuildContext context) {
     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: const Color.fromARGB(0, 56, 44, 44),
      statusBarIconBrightness: Brightness.dark,
    ));

    return MaterialApp(
      title: 'Flutter ListView with Page Navigation',
      home: adveristpage(),
    );
  }
}

class adveristpage extends StatefulWidget {
  const adveristpage({super.key});

  @override
  _adveristpageState createState() => _adveristpageState();
}

class _adveristpageState extends State<adveristpage> {
 // int _selectedIndex = 3;
  int appbarindex=0;
late Color backgroundColor;

String tit1='الرسائل';
//int internet=0;
//late Timer _timer;
 // List<Map<String, dynamic>> _data = [];
   late Future<List<List<dynamic>>> futureTextItems;
   // ignore: prefer_typing_uninitialized_variables
    var  textItems;
   String firstcall='';
   int ischkactv=0; 
   int iscardircpag=1;
   int _selectedIndex =2; // Track the selected index
//Color _selectedColor = Colors.red; // Default color
    int delstep=0;
    int msgcols=0;
    int msgopen=0;
  
//late Database _database;
  @override
void initState() {
  super.initState();
  print('tyuiorr ');
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final arguments1 = ModalRoute.of(context)?.settings.arguments;
    if (arguments1 != null && arguments1 is Map) {
       print('tyuiorr123 ');
      final Map arguments = arguments1;

       
       if (arguments['messge']!='')
       {
         message(arguments['messge'], context);
       }
        firstcall = arguments['firstcall'];
      setState(() {
        iscardircpag = arguments['secnum'];
      });
    }
  });
   print('tyuiorr1 '+ iscardircpag.toString());
  futureTextItems = getdata();
}
   Future<void>activchek(int activ)  async {
     setState(() {
       ischkactv=0;
      if(activ==0)
      {
        tit1='الرسائل';
         delstep=0;
        
         for(int i=0;i<textItems.length;i++)
   {
     setState(() {
     
          textItems[i][5]=0;
        
    });
      
   }
        
      }
      else
      {
        if ( msgopen>0)
        {
           ischkactv=1;
            tit1='حدد الرسائل ثم اضغط مسح';
         for(int i=0;i<textItems.length;i++)
   {
     setState(() {
      if( textItems[i][4] == 1)
      {
        
         textItems[i][6]=0;
          textItems[i][5]=1;
         
      }
  
    });
      
   }
        }

       

      

      }
     

    
      });
  

   }


 Future<void>del_rec() async {
  // Get a reference to the database.
  
 

  // Delete the record from the table where id matches.
  try
  {

    int i = 0;
while (i < textItems.length) {
  if (textItems[i][6] == 1) {
    await Databasecar.delitem(i);

    setState(() {
      textItems.removeAt(i);
    });
  } else {
    i++; // Move to the next item only if no deletion occurred
  }
}

  
   }
  catch(e)
  {
     message(e.toString(), context);
  }
 
}



   Future<List<List<dynamic>>>  getdata()   async {
  
print('dfgggggggg');

     // _data = await db.query('items');

     List<Map<String, dynamic>> result1 = await Databasecar.selquery('''SELECT stuitem, 
      count(stuitem) as rec_no FROM items GROUP BY stuitem  ORDER BY stuitem DESC''' );

    print('dfgggggggg   '+  result1.length.toString());
 if (result1.length>1) {
    // Extract the first result row and assign it to your variables
     msgcols     = result1[0]['rec_no'];
     msgopen = result1[1]['rec_no'];
      
   
  }

print('dfghhjj   '+ msgcols.toString()+'      '+msgopen.toString());
     List<Map<String, dynamic>> result = await Databasecar.selquery(
  '''select id,detail,imageUrl,webUrl,stuitem, 0  as isvisable, 0 as ischecked
   FROM items'''
  
);

print('dfghytuu  '+result.toString());
   List<List<dynamic>> itemsList = result.map((row) {
    return [
      row['id'], 
       row['detail'],
       row['imageUrl'],
       row['webUrl'],
        row['stuitem'],
        row['isvisable'],
        row['ischecked'], 
     
    ];
  }).toList();

 

  // Return the result as a list of lists
  return itemsList;

   
      
 
    // Retrieve the inserted data
   
   //  return insertedData;
    
   
  }

   

 void _onItemTapped(int index) {

  print('ddddfggff  '+index.toString());
   
 //  if(_selectedIndex!=index || _selectedColor!=Colors.red)
  // {
if(index!=0 && _selectedIndex==0)
{
     activchek(0);
}
   _selectedIndex=index;
 //  _selectedColor!=Colors.red;
     
    
 //  }
  
      switch (index) {
      case 0:
        print('rrttww   '+delstep.toString());
        if ( delstep==0)

        {
           activchek(1);
          if( ischkactv==1)
          {
              delstep++;
          }
          else

          {
             _selectedIndex=2;
          }
          
            
        }
         
         else
     {
          del_rec(); 
         delstep=0;
          activchek(0);
         _selectedIndex=2;
     }
        

        break;
      case 1:

      if(msgcols>40)
      {
        message("يجب قراءة بعض الرسائل الغير مقروءة حتى يمكن الانتقال الى الصفحة", 
        context);
        _selectedIndex=2;
        return;
      }
        print('rrt1');
        if (firstcall=='f')
        {
           print('rrt11');
             Navigator.pop(context);
        }
        else
      {
        
         
         if(iscardircpag==1)
         {
          print('rrt2');
              Navigator.pushAndRemoveUntil(
           context,
           MaterialPageRoute(builder: (context) =>const cardircpage()),
           (Route<dynamic> route) => false, // This condition removes all previous routes
           );
         }
         else
         {
           print('rrt3');
           Navigator.pushAndRemoveUntil(
            context,
           MaterialPageRoute(builder: (context) =>const driverlocpage()),
          (Route<dynamic> route) => false, // This condition removes all previous routes
);
         }

        
        
        // Navigator.pushNamed(context, '/driverloc');
      }
      
           
        break;
    
       //  case 3:
        
       // break;
    }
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

  Future <int> validateUrl(String url, int id) async {
 
 
 if (await internetconnect()){
   await Databasecar.updatitems(1);
   
     
      launch(url);
     return 1;
    
    }
    return 0;
 }


@override
  Widget build(BuildContext context) {
    
      // ignore: deprecated_member_use
      //var futureTextItems;
      return WillPopScope(
      onWillPop: () async {
        
         Navigator.pushAndRemoveUntil(
                     context,
                     MaterialPageRoute(builder: (context) =>startpage(),                            
                    
                     ),
                     (Route<dynamic> route) => false, // This condition removes all previous routes
                      );
        return false; 
      },
    child: Scaffold(
           backgroundColor: const Color.fromARGB(255, 15, 67, 109),
       appBar: AppBar(
  title: Text(tit1,
      style: TextStyle(
      fontSize:  ischkactv==1 ? 15 : 20,
 // Change this to adjust the font size
      fontWeight: FontWeight.bold, // Optional: Customize the font weight
      color: Colors.black, // Optional: Customize the font color
    ),
  ),
   centerTitle: true,
  
  leading: Row(
    mainAxisSize: MainAxisSize.min, // Shrinks Row to fit contents
    children: [
      Visibility(
        visible: ischkactv==1, // Set visibility condition for the first icon button
        child: IconButton(
          onPressed: () async {
             activchek(0);
              _selectedIndex=2;
          
          },
          icon: const Icon(Icons.keyboard_backspace, color: Color.fromARGB(255, 24, 71, 102)), // First icon button
        ),
      ),

       Visibility(
        visible: ischkactv==0,
        child: IconButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ConInfoPage(),
            ),
          );
        },
        icon: const Icon(Icons.call, color: Colors.green), // Second icon button
      ),
       ),
    ],
  ),
),
  
        body:
         FutureBuilder<List<List<dynamic>>>(
           
        future:  futureTextItems ,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show a loading indicator while waiting for data
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            // Show an error message if data loading fails
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            // Build the UI with the loaded data
            textItems ??= snapshot.data!;
            
              return ListView.builder(
  itemCount: textItems.length,
  itemBuilder: (context, index) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0), // Add margin around each item
      decoration: BoxDecoration(
        color: Colors.white, // White background for each item
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black12, // Shadow color
            blurRadius: 6.0, // Spread of the shadow
            offset: Offset(0, 2), // Position of the shadow
          ),
        ],
      ),
      child: ListTile(
        leading: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Visibility(
              visible: textItems[index][5] == 1,
              child: Checkbox(
                value: textItems[index][6] == 1,
                onChanged: (bool? value) {
                  setState(() {
                    textItems[index][6] = value! ? 1 : 0;
                  });
                },
              ),
            ),
            Visibility(
              visible: textItems[index][4] == 0,
              child: const Icon(
                Icons.circle,
                color: Color.fromARGB(255, 22, 7, 110),
                size: 15,
              ),
            ),
          ],
        ),
        subtitle: Row(
          children: [
            Expanded(
              child: Text(
                textItems[index][1],
                textAlign: TextAlign.right,
              ),
            ),
            const SizedBox(width: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                textItems[index][2],
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  } else {
                    return const CircularProgressIndicator();
                  }
                },
              ),
            ),
          ],
        ),
        onTap: () {
          validateUrl(textItems[index][3], textItems[index][0]).then((value) {
            print('xcvbnm   '+value.toString());
            if (value == 1) {
              setState(() {
                msgopen++;
                msgcols--;
                textItems[index][4] = 1;
              });
            }
          });
        },
      ),
    );
  },
);
 
            
      


          }
        },
      ),
               bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
         selectedItemColor:Colors.red, // Color of selected icon
        unselectedItemColor: Colors.grey, // Color of unselected icon
        onTap: _onItemTapped,
        items:  [
         
          BottomNavigationBarItem(
            icon: Icon(Icons.delete),
            label: 'مسح',
             tooltip: 'مسح الرسائل المفتوحة',
          ),
         
        //  if (iscardircpag != 3)
          BottomNavigationBarItem(
           
         icon: Icon(
    iscardircpag == 2 ? Icons.person : Icons.directions_bus_sharp,
//  color: iscardircpag == 1 ? Colors.blue : Colors.red,
  ),
  label: iscardircpag == 2 ? 'السائق' : 'وين الباص',
  tooltip: iscardircpag == 2 ? 'السائق' : 'وين الباص',  
           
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
 
 

