import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/theme/app_theme.dart';
import 'package:flutter_application_1/presentation/providers/chat_provider.dart';
import 'package:flutter_application_1/presentation/screens/chat/chat_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_)=>ChatProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Yes No App',
        theme: AppTheme(selectedColor: 6).theme(),
        home: const ChatScreen(),
        // home: Scaffold(
        //   appBar: AppBar(
        //     title: const Text('Material app Bar'),
        //   ),
        //   body: Center(
        //     child:FilledButton.tonal(
        //       onPressed: (){}, child: Text('Click me')) ,),
        // )
        ),
    );
  }
}


