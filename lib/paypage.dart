import 'package:flutter/material.dart';
//import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cvv = '';
  String cardHolder = '';
  bool isProcessing = false;

  Future<void> _processPayment() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() {
      isProcessing = true;
    });

    try {
      // 1. Call your backend to create PaymentIntent

     var  uri = Uri.http('192.168.0.190:3000','/payment/payfees');

var response = await http.post(
  uri,
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({'amount': 5000}), // 5000 cents = $50
);


   

      final jsonResponse = jsonDecode(response.body);
      //final clientSecret = jsonResponse['clientSecret'];

      // 2. Initialize the payment sheet
    //  await Stripe.instance.initPaymentSheet(
      //  paymentSheetParameters: SetupPaymentSheetParameters(
        //  paymentIntentClientSecret: clientSecret,
          //merchantDisplayName: 'Your App Name',
       //  ),
      //);

      // 3. Present the payment sheet
      //await Stripe.instance.presentPaymentSheet();

      

      // 4. Success
      setState(() {
        isProcessing = false;
      });

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("تم الدفع ينجاح"),
          content: const Text("شكرا لمساهمتك بأنجاح التطبيق"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context, {'paysec': 1});
              },
              child: const Text("غلق"),
            )
          ],
        ),
      );
    } catch (e) {
      setState(() {
        isProcessing = false;
      });
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("فشل الدفع"),
          content: Text("حدث خطأ أثناء الدفع: $e"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إغلاق"),
            )
          ],
        ),
      );
    }
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required Function(String?) onSaved,
    required String? Function(String?) validator,
    TextInputType inputType = TextInputType.text,
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        keyboardType: inputType,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: validator,
        onSaved: onSaved,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("دفع"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                label: "Card Holder Name",
                icon: Icons.person,
                validator: (value) =>
                    value!.isEmpty ? "Enter cardholder name" : null,
                onSaved: (value) => cardHolder = value!,
              ),
              _buildTextField(
                label: "Card Number",
                icon: Icons.credit_card,
                inputType: TextInputType.number,
                validator: (value) =>
                    value!.length != 16 ? "Enter a valid 16-digit card number" : null,
                onSaved: (value) => cardNumber = value!,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: "Expiry Date",
                      icon: Icons.date_range,
                      inputType: TextInputType.datetime,
                      validator: (value) => value!.isEmpty ? "MM/YY" : null,
                      onSaved: (value) => expiryDate = value!,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      label: "CVV",
                      icon: Icons.lock,
                      inputType: TextInputType.number,
                      obscure: true,
                      validator: (value) =>
                          value!.length != 3 ? "Enter a 3-digit CVV" : null,
                      onSaved: (value) => cvv = value!,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isProcessing ? null : _processPayment,
                child: isProcessing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("ادفع الان"),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Cancel payment
                },
                child: const Text(
                  "الغاء",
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
