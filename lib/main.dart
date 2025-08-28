import 'package:flutter/material.dart';
import 'package:packages_sample/image_gallery.dart';
import 'package:packages_sample/sample_storages.dart';
import 'package:packages_sample/view/packages_sample.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ImageGallery(),
    );
  }
}
