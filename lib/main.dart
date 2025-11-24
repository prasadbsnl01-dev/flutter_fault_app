import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/book_fault_screen.dart';
import 'screens/fault_list_screen.dart';
import 'screens/fault_detail_screen.dart';

void main() {
  runApp(const FaultBookingApp());
}

class FaultBookingApp extends StatelessWidget {
  const FaultBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Fault Booking App",
      theme: ThemeData(primarySwatch: Colors.blue),

      // initial route
      initialRoute: '/',

      routes: {
        '/': (context) => const HomeScreen(),
        '/bookFault': (context) => const BookFaultScreen(),
        '/faultList': (context) => const FaultListScreen(),
        '/faultDetail': (context) => const FaultDetailScreen(),
      },
    );
  }
}
