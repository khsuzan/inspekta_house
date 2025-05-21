import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../components/app_bars.dart';
import 'controller_image_scan.dart';

class ScreenImageScan extends StatefulWidget {
  const ScreenImageScan({super.key});

  @override
  State<ScreenImageScan> createState() => _ScreenImageScanState();
}

class _ScreenImageScanState extends State<ScreenImageScan> {
  late CameraController cameraController;
  final ImagePicker picker = ImagePicker();
  late ControllerImageScan controller;

  @override
  void initState() {
    super.initState();
    controller = ControllerImageScan();
    // final cameras = ServiceCamera().cameras;
    // controller = CameraController(cameras[0], ResolutionPreset.max);
    // cameraController
    //     .initialize()
    //     .then((_) {
    //       if (!mounted) {
    //         return;
    //       }
    //       setState(() {});
    //     })
    //     .catchError((Object e) {
    //       if (e is CameraException) {
    //         switch (e.code) {
    //           case 'CameraAccessDenied':
    //             // Handle access errors here.
    //             break;
    //           default:
    //             // Handle other errors here.
    //             break;
    //         }
    //       }
    //     });
  }

  @override
  void dispose() {
    // cameraController.dispose();
    controller.dispose();
    super.dispose();
  }

  void _pickImageOrVideo() async{
    debugPrint("Galler click");
    final XFile? media = await picker.pickMedia();
  }

  @override
  Widget build(BuildContext context) {
    // if (!controller.value.isInitialized) {
    //   return Container();
    // }
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: MyAppBar(title: "Inspekta House"),
      body: Container(color: Colors.grey,),
      // body: CameraPreview(controller),
      bottomNavigationBar: CameraControlBar(
        isVideoMode: false,
        isRecording: false,
        onCapturePressed: () {},
        onGalleryPressed: _pickImageOrVideo,
        onToggleMode: () {},
      ),
    );
  }
}
