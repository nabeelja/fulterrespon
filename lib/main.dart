import 'package:flutter/material.dart';
import 'start.dart';
import 'package:getbus/database.dart'; // Import your DatabaseHelper

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensures async code runs before app starts
await Databasecar.deleteDB(); // Delete the database
  await Databasecar.getDatabase(); // Open database at app start
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void dispose() {
    Databasecar.closeDatabase(); // ✅ Close database when app exits
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
      initialRoute: '/start', // ✅ Make sure this matches your routes
      routes: {
        '/start': (context) =>startpage(), // ✅ Make sure class name is correct
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      body: Center(
        child: Text('Welcome to the Home Page'),
      ),
    );
  }
}
