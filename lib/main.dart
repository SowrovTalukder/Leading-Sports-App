import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/splash_screen.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Replace with your project URL and Anon Key
  await Supabase.initialize(
    url: 'https://lsymkxwynggfrqlqgtzi.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxzeW1reHd5bmdnZnJxbHFndHppIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc3Nzc0MjAsImV4cCI6MjA4MzM1MzQyMH0.uIZRVv_gcchupfM-hRUGc6RlNNYl6u-pSKI5sJiruc4',
  );

  runApp(const LeadingSportsApp());
}

class LeadingSportsApp extends StatelessWidget {
  const LeadingSportsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leading Sports App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
      ),
      home: const SplashScreen(),
    );
  }
}