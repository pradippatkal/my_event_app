import 'package:flutter/material.dart';
import 'package:my_event_app/screens/login_screen.dart';
import 'package:my_event_app/screens/register_screen.dart';
import 'package:my_event_app/screens/splash_screen.dart';
import 'package:provider/provider.dart';

import './providers/auth_provider.dart';
import './providers/event_provider.dart';
import './screens/booking_screen.dart';
import './screens/create_event_screen.dart';
import './screens/event_detail.dart';
import './screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyEventApp());
}

class MyEventApp extends StatelessWidget {
  const MyEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'My Events',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          scaffoldBackgroundColor: Colors.white,
        ),
        // initialRoute: '/login',
        home: SplashScreen(),
        routes: {
          '/login': (context) => LoginScreen(),
          '/signup': (context) => RegisterScreen(),
          '/home': (context) => HomeScreen(),
          '/eventDetail': (context) => EventDetailScreen(),
          '/booking': (context) => BookingScreen(),
          '/createEvent': (context) => CreateEventScreen(),
        },
      ),
    );
  }
}
