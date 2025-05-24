import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inspekta_house/screens/image/screen_image.dart';
import 'package:inspekta_house/screens/video/screen_video.dart';
import 'package:inspekta_house/service/processing_state.dart';

import '../components/app_bars.dart';
import 'controller_image_scan.dart';

// class ScreenImageScan extends GetView<ControllerImageScan> {
//   const ScreenImageScan({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final color = Colors.black87;
//     return Scaffold(
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//       backgroundColor: color,
//       appBar: MyAppBar(title: "Inspekta House"),
//       body: Obx(() {
//         final mode = controller.screenState.value;
//         return switch (mode) {
//           Mode.video => ScreenVideo(),
//           Mode.image => ScreenImage(),
//         };
//       }),
//       bottomNavigationBar: ImageControlBar(
//         isVideoMode: controller.screenState.value == Mode.video,
//         isRecording: false,
//         onCapturePressed: controller.captureMedia,
//         onGalleryPressed: controller.pickImageOrVideo,
//         onToggleMode: controller.toggleMode,
//       ),
//     );
//   }
// }
