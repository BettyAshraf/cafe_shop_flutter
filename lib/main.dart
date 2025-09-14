import 'package:cafe/home.dart';
import 'package:cafe/prov/prov.dart';
import 'package:cafe/shop/details.dart';
import 'package:cafe/shop/done.dart';
import 'package:cafe/shop/shop.dart';
import 'package:cafe/sign/signin.dart';
import 'package:cafe/sign/signup.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    {
      return ChangeNotifierProvider(
        create: (context) => Control(),

        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Home(),

          routes: {
            'signin': (context) => Signin(),
            'Signup': (context) => Signup(),
            'signinn': (context) => Shop(),
            'signup': (context) => Shop(),
            'done': (context) => Shop(),
            'shopp': (context) => Details(),
            'skip': (context) => Shop(),
            'donee': (context) => Done(),
          },
        ),
      );
    }
  }
}
