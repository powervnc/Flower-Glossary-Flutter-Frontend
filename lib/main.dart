import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/provider/provider.dart';
import 'package:flutter_flowers_with_server/repository/flower_repository.dart';
import 'package:flutter_flowers_with_server/repository/unified_repository.dart';
import 'package:flutter_flowers_with_server/sockets/web_socket_service.dart';
import 'package:flutter_flowers_with_server/widgets/screens/add_page.dart';
import 'package:flutter_flowers_with_server/widgets/screens/home_page.dart'; 
import 'package:provider/provider.dart';
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WebSocketService(),
      child: const MyApp(),
    )
    
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(), 
        '/add-plant': (context) => AddPlantScreen(), 
      },
    );
  }
}
