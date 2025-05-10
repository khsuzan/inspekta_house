import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:house_tracky/screens/screen_image_scan.dart';
import 'package:house_tracky/service/service_camera.dart';
import 'package:house_tracky/theme.dart';

/*============================Main Parent Widget===============================*/
class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'House Tracky',
      theme: MyTheme.theme,
      home: const ScreenImageScan(),
    );
  }
}

/*==================================ENTRY======================================*/
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ServiceCamera().init();
  runApp(const MyApp());
}
