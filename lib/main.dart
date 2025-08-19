import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riverpod/riverpod.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
        create: (_)=> Counter(),
    child: const MyApp(),
    )
  );
  }
class Counter extends ChangeNotifier{
  int value=0;
  void increment (){
    value++;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(
          
        ),
        body: Center(
          child: Consumer(builder: context,counter),
        ),
      ),
    );
  }
}
