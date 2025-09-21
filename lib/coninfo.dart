import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ConInfoPage extends StatefulWidget {
  const ConInfoPage({super.key});

  @override
  _ConInfoPageState createState() => _ConInfoPageState();
}

class _ConInfoPageState extends State<ConInfoPage> {
  bool isLogoutVisible = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'معلومات الاتصال',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          actions: [
            if (isLogoutVisible)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.black),
                      onPressed: () {
                        setState(() {
                          isLogoutVisible = false;
                        });
                        // Add logout logic here
                      },
                    ),
                    const Text(
                      'تسجيل الخروج',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/logo6.png',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 30),

                  buildInfoCard('للشكوى على السواق'),
                  const SizedBox(height: 12),
                  buildInfoCard('للاعلان في التطبيق'),
                  const SizedBox(height: 12),
                  buildInfoCard('للدعم الفني والمقترحات'),
                  const SizedBox(height: 30),

                  const Text(
                    'المراسلة على الواتسب',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF006699),
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.call, color: Colors.green, size: 28),
                      SizedBox(width: 10),
                      Text(
                        '345678907766554',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  ElevatedButton.icon(
                    onPressed: () {
                      validateUrl("https://wa.me/9647824786279", context);
                    },
                    icon: const Icon(Icons.message, color: Colors.white),
                    label: const Text(
                      "راسلنا عبر واتساب",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInfoCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.circle, size: 12, color: Color.fromARGB(255, 224, 20, 20)),
        ],
      ),
    );
  }

  void message(String txt, BuildContext context2) {
    showDialog(
      context: context2,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(txt),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }

  void validateUrl(String url, BuildContext context1) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      message("الرابط غير صالح: $url", context1);
    }
  }
}
