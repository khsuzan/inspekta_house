import 'dart:developer';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:house_tracky/service/service_camera.dart';

import '../components/app_bars.dart';

class ScreenImageScan extends StatefulWidget {
  const ScreenImageScan({super.key});

  @override
  State<ScreenImageScan> createState() => _ScreenImageScanState();
}

class _ScreenImageScanState extends State<ScreenImageScan> {
  late CameraController controller;

  @override
  void initState() {
    super.initState();
    final cameras = ServiceCamera().cameras;
    controller = CameraController(cameras[0], ResolutionPreset.max);
    controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
          // Handle access errors here.
            break;
          default:
          // Handle other errors here.
            break;
        }
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return Container();
    }
    return Scaffold(
      appBar: MyAppBar(title: "Home Tracky"),
      body: CameraPreview(controller),
      // bottomNavigationBar: CameraControlBar(),
    );
  }
}
