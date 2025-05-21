import 'package:flutter/material.dart';
import 'package:supanotes/Pages/add.dart';
import 'package:supanotes/Pages/myhomepage.dart';
import 'package:supanotes/Theme/theme.dart';
import 'package:supanotes/Theme/util.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    TextTheme textTheme = createTextTheme(context, "Acme", "Acme");

    MaterialTheme theme = MaterialTheme(textTheme);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      home: const MyHomePage(title: 'Flutter SupaNotes'),
      debugShowCheckedModeBanner: false,

      routes: <String, WidgetBuilder>{
        '/route1': (BuildContext context) => Add(title: 'Add Text'),
      },
    );
  }
}
