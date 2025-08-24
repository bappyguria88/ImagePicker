import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Picker Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ImagePickerPage(),
    );
  }
}

class ImagePickerPage extends StatefulWidget {
  const ImagePickerPage({super.key});

  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImageGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if(pickedFile != null){
      _imageFile = File(pickedFile.path);
      setState(() {});
    }
  }

  Future<void> _pickImageCamara()async{
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if(pickedFile != null){
      _imageFile = File(pickedFile.path);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Image Picker Example")),
      body: Center(
        child: _imageFile == null
            ? const Text("No image selected")
            : Image.file(_imageFile!,
                width: 200, height: 200, fit: BoxFit.cover),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: _pickImageGallery,
            child: const Icon(Icons.photo),
          ),
          SizedBox(width: 10,),
          FloatingActionButton(
            onPressed: _pickImageCamara,
            child: const Icon(Icons.camera),
          ),
        ],
      )
    );
  }
}
