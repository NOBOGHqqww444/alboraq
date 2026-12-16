
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
void main() {
  runApp(const ProviderScope(child: BuraqApp()));
}
class BuraqApp extends StatelessWidget {
  const BuraqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بُراق',
      debugShowCheckedModeBanner: false,
    );
  }
}