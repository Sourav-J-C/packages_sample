import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

class PackagesSample extends StatefulWidget {
  const PackagesSample({super.key});

  @override
  State<PackagesSample> createState() => _PackagesSampleState();
}

class _PackagesSampleState extends State<PackagesSample> {
  String? imagePath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imagePath != null) Image.file(File(imagePath!)),
            // CachedNetworkImage(
            //   imageUrl:
            //       "https://images.ctfassets.net/3mv54pzvptwz/7Jj4ryLGJazS8pDUlCK2Vg/0720ffad6fe1c0587dd1f9df0c323b01/54331642772_05fa9ffe6b_o_dentro.jpg",
            //   placeholder: (context, url) => CircularProgressIndicator(),
            //   errorWidget: (context, url, error) => Icon(Icons.error),
            // ),
            ElevatedButton(
              onPressed: () async {
                final ImagePicker picker = ImagePicker();
                final XFile? image =
                    await picker.pickImage(source: ImageSource.camera);
                // print(image?.path);
                // Share.share('check out my website https://example.com');
                if (image != null) {
                  imagePath = image.path;
                  setState(() {});
                }
              },
              child: Text('pick image'),
            )
          ],
        ),
      ),
    );
  }
}
