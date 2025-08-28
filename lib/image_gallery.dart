import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key});

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}


class _ImageGalleryState extends State<ImageGallery> {
  List<XFile>pickedImages=[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () async
      {
       final ImagePicker picker = ImagePicker();
       ImagePicker = 
       
        
      }),
    );
  }
}
