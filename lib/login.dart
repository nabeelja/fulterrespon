//import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:getbus/chngpasword.dart';
import 'package:getbus/database.dart';
import 'package:getbus/network_service_dio.dart';
import 'package:getbus/paypage.dart';
//import 'package:http/http.dart' as http;
import 'adverist.dart';
import 'register_page.dart'; // Import the new Register Page

class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تسجيل الدخول',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: loginpage(),
    );
  }
}

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  _loginpageState createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String srvmsg = 'تسجيل الدخول';
  late  String? secnum='';
  String session='';

  @override
  void initState()  {
    super.initState();
  

  WidgetsBinding.instance.addPostFrameCallback((_) {

 final arguments1 = ModalRoute.of(context)?.settings.arguments;
    if (arguments1 != null && arguments1 is Map) {
     
      final Map arguments = arguments1;
    
        secnum = arguments['secnum'];
    
    }


   



  
  });

   print('wertyu  '+secnum.toString());
  // message("3", context);
  }

  Future<void> chekloginfromserver(String unam1, String pword1) async {

   //  List <dynamic> data = [];
    print('dghjkl  '+secnum.toString()+'    '+unam1+'    ' + pword1);
  
   // Uri uri;
   

       var result1;


  final service = NetworkServiceDio();
 String uri =  'http://192.168.0.190:3000/drvlogns/drvlogin';

       
      if(secnum=='2')
      {
        print('driver');
   


      }

else
{
 print('user');

 uri =  'http://192.168.0.190:3000/usrlogns/usrlogin';
    
}

result1 = await service.post(
   uri,
    headers: {'Content-Type': 'application/json'},
  body: {
     'username': unam1.trim(),
    'password': pword1.trim(),
  
   
  },
  );
 
 var data =result1.data;


print('ertyty1  '+result1.status.toString());

         switch (result1.status) {
     
    case NetworkStatus.success:

 
  
        print('fddsssrt  '+data['session'].toString());
         
        await Databasecar.updatesetting('session',  data['session']);
        //await Databasecar.updatesetting('sesiontime', DateTime.now().toString());
        
         Navigator.pop(context, {'session': data['session'].toString()});
        break;

      case NetworkStatus.servermsg:
        
      message(result1.message);
      
       
       
        break;

      
          case NetworkStatus.needpay:

      
        
       // you must pay fees
         final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentPage(),
       settings: RouteSettings(
            arguments: {'session':data[0]['session'].toString(), },              
                    
       ),
      ),
    );


       print('ewqrrrr '+result.toString());
      if (result != null) { // pay Successed
        
     

         /////////////////////////////////////////////////////////////
        await Databasecar.updatesetting('session',  data['session'].toString());
       // await Databasecar.updatesetting('sesiontime', DateTime.now().toString());
        
         Navigator.pop(context, {'session': data['session'].toString()});
        }
      
      else
      Navigator.pop(context);

        break;  

        case NetworkStatus.errmsg:
        //user can not log sec driver
        print('ttrruu1');
       message(result1.message);
        break;

       

         }
       //    setState(() {
      //  srvmsg;
    //  });
     
    
  }

  void message(String rr) {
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
              child: Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('تسجيل الدخول'),
    ),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                children: [
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'اسم المستخدم',
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    textAlign: TextAlign.right,
                    validator: (value) =>
                        value!.isEmpty ? 'الرجاء إدخال اسم المستخدم' : null,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      prefixIcon: const Icon(Icons.lock),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    textAlign: TextAlign.right,
                    validator: (value) =>
                        value!.isEmpty ? 'الرجاء إدخال كلمة المرور' : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        String username = _usernameController.text;
                        String password = _passwordController.text;
                        chekloginfromserver(username, password);
                      }
                    },
                    child: const Text('تسجيل الدخول'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => adveristpage(),
                          settings: const RouteSettings(arguments: {'secnum': 0}),
                        ),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text('إلغاء'),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () async {
                      var result1 = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      );
                      if (result1 != null && result1['session'] == 200) {
                        // handle successful registration if needed
                      }
                    },
                    child: const Text('إنشاء حساب جديد', style: TextStyle(color: Colors.blue)),
                  ),
                  TextButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangePassword(),
                          settings: const RouteSettings(arguments: 0),
                        ),
                      );
                    },
                    child: const Text('تغير كلمة المرور؟', style: TextStyle(color: Colors.blue)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

  // Show the Forget Password dialog
/*  void _showForgetPasswordDialog() {
    TextEditingController emailController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('استرجاع كلمة المرور'),
          content: TextField(
            controller: emailController,
            decoration: InputDecoration(hintText: 'أدخل البريد الإلكتروني'),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('إلغاء'),
            ),
            TextButton(
              onPressed: () {
                String email = emailController.text;
                _sendPasswordResetRequest(email);
                Navigator.of(context).pop();
              },
              child: Text('إرسال'),
            ),
          ],
        );
      },
    );
  }

  // Send password reset request
  Future<void> _sendPasswordResetRequest(String email) async {
    try {
      final response = await http.post(
        Uri.parse('https://yourserver.com/reset_password.php'),
        body: {'email': email},
      );
      if (response.statusCode == 200) {
        // Handle the response from your server, e.g., show a success message
        message('تم إرسال رابط استرجاع كلمة المرور إلى بريدك الإلكتروني');
      } else {
        message('حدث خطأ، يرجى المحاولة مرة أخرى');
      }
    } catch (e) {
      message('حدث خطأ، يرجى المحاولة مرة أخرى');
    }
  }
  */
}
