import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/data_provider.dart';
import 'services/appwrite_client.dart';
import 'screens/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Appwrite
  AppwriteClient.instance;
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()..init()),
        ChangeNotifierProxyProvider<AuthProvider, DataProvider?>(
          create: (context) => null,
          update: (context, authProvider, previous) {
            if (authProvider.currentUser != null) {
              return DataProvider(authProvider);
            }
            return null;
          },
        ),
      ],
      child: MaterialApp(
        title: 'Notes App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: const Color(0xFFFFF8E1),
        ),
        home: const AuthWrapper(),
      ),
    );
  }
}
