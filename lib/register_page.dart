import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:getbus/database.dart';
import 'package:getbus/paypage.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool isProcessing = false;

  Future<void> createUser(String username, String email, String password) async {
    try {
      final uri = Uri.http('192.168.0.190:3000', '/register/usrreg');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 10));

      switch (response.statusCode) {
        case 200:
          final data = jsonDecode(response.body);
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const PaymentPage(),
              settings: RouteSettings(arguments: {'session': data['session']}),
            ),
          );

          if (result != null) {
            await Databasecar.updatesetting('session', data['session']);
            await Databasecar.updatesetting('sesiontime', DateTime.now().toString());
            Navigator.pop(context, {'session': data['session']});
          }
          break;
        case 401:
          showMessage('هذا الاسم مستخدم اختر اسم غيره');
          break;
        case 404:
          showMessage('لم يتم التسجيل حاول مرة اخرى');
          break;
      }
    }  on SocketException {
    // No internet connection
     showMessage('تاكد من وجود الانترنيت');
  } on TimeoutException {
    // Server did not respond
    showMessage('لا يوجد اتصال بالسيرفر حاول في وقت لاحق');
   
  }  catch (e) {
   
     showMessage('ارسل هذه الرسلة للصيانة'+e.toString());
   
  }    
  }

  void showMessage(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          )
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool obscure = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء حساب جديد')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                label: 'اسم المستخدم',
                icon: Icons.person,
                controller: _usernameController,
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال اسم المستخدم' : null,
              ),
              _buildTextField(
                label: 'البريد الإلكتروني',
                icon: Icons.email,
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'الرجاء إدخال البريد الإلكتروني';
                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+').hasMatch(value)) {
                    return 'الرجاء إدخال بريد إلكتروني صالح';
                  }
                  return null;
                },
              ),
              _buildTextField(
                label: 'كلمة المرور',
                icon: Icons.lock,
                controller: _passwordController,
                obscure: true,
                validator: (value) => value!.isEmpty ? 'الرجاء إدخال كلمة المرور' : null,
              ),
              _buildTextField(
                label: 'تأكيد كلمة المرور',
                icon: Icons.lock_outline,
                controller: _confirmPasswordController,
                obscure: true,
                validator: (value) =>
                    value != _passwordController.text ? 'كلمة المرور غير متطابقة' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isProcessing
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          setState(() => isProcessing = true);
                          createUser(
                            _usernameController.text,
                            _emailController.text,
                            _passwordController.text,
                          ).whenComplete(() => setState(() => isProcessing = false));
                        }
                      },
                child: isProcessing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('إنشاء حساب'),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ),
      ),

    );
  }
}
