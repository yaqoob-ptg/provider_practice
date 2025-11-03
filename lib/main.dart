import 'package:provider/provider.dart';
import 'package:provider_practice/providers/countProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider_practice/providers/example1Provider.dart';
import 'package:provider_practice/providers/example2Provider.dart';
import 'package:provider_practice/views/countView.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => Example1provider()),

        ChangeNotifierProvider(create: (_) => Example2provider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage(title: 'Count with Provider'),
      ),
    );
  }
}
