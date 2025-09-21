// change_password_screen.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  _ChangePasswordState createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  String srvmsg = 'تغير كلمة السر';

  Future<void> changePassword(String currentPassword, String newPassword) async {
    
    try {
      String data1 = "";
      final response = await http.get(Uri.parse(
          'https://yourserver.com/change_password.php?currentPassword=$currentPassword&newPassword=$newPassword'));
      if (response.statusCode == 200) {
        
         data1 = response.body;

      } 
      
       if (data1 == "logerr") {
        srvmsg = ' خطأ في اسم المستخدم او كلمة المرور ';
      } else if (data1 == "usederr") {
        srvmsg = 'هذاالحساب مستخدم';
      } else if (data1 != "") {
         Navigator.pop(context);
      }
      setState(() {
        srvmsg;
      });
      
    } catch (e) {
      // Handle network error
    }
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      automaticallyImplyLeading: false,
      title: Text(srvmsg, style: const TextStyle(fontSize: 10.0)),
    ),
    body: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              controller: _currentPasswordController,
              decoration: InputDecoration(
                labelText: 'كلمة المرور الحالية',
              ),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال كلمة المرور الحالية';
                }
                return null;
              },
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: _newPasswordController,
              decoration: InputDecoration(
                labelText: 'كلمة المرور الجديدة',
              ),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال كلمة المرور الجديدة';
                }
                return null;
              },
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: _confirmPasswordController,
              decoration: InputDecoration(
                labelText: 'تأكيد كلمة المرور الجديدة',
              ),
              obscureText: true,
              validator: (value) {
                if (value != _newPasswordController.text) {
                  return 'كلمة المرور غير متطابقة';
                }
                return null;
              },
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  String currentPassword = _currentPasswordController.text;
                  String newPassword = _newPasswordController.text;
                  changePassword(currentPassword, newPassword);
                }
              },
              child: Text('تغيير كلمة المرور'),
            ),
            SizedBox(height: 10.0),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Navigates back to the previous screen
              },
              child: Text('إلغاء'), //style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    ),
  );
}

 
}
