
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/time_entry_provider.dart';
import 'screens/time_tracking_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = TimeEntryProvider();
  await provider.loadFromStorage();

  runApp(MyApp(initialProvider: provider));
}

class MyApp extends StatelessWidget {
  final TimeEntryProvider initialProvider;
  const MyApp({super.key, required this.initialProvider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: initialProvider,
      child: MaterialApp(
        title: 'Application Suivi Temps',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          useMaterial3: false,
        ),
        home: const TimeTrackingHomeScreen(),
      ),
    );
  }
}