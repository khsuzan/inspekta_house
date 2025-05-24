import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../components/app_bars.dart';
import 'controller_image_scan.dart';

class ScreenImageScan extends GetView<ControllerImageScan> {
  const ScreenImageScan({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Colors.black87;
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: color,
      appBar: MyAppBar(title: "Inspekta House"),
      body: Obx(() {
        final media = controller.pickedMedia.value;

        return AnimatedSwitcher(
          duration: Duration(milliseconds: 500),
          switchInCurve: Curves.easeIn,
          switchOutCurve: Curves.easeOut,
          child: media == null
              ? (controller.cameraController.value != null &&
              controller.cameraController.value!.value.isInitialized)
              ? Listener(
            key: ValueKey("camera-preview"),
            onPointerDown: (_) => controller.updatePointers(controller.pointers.value + 1),
            onPointerUp: (_) => controller.updatePointers(controller.pointers.value - 1),
            child: CameraPreview(
              controller.cameraController.value!,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onScaleStart: controller.handleScaleStart,
                onScaleUpdate: controller.handleScaleUpdate,
              ),
            ),
          )
              : Center(
            child: CircularProgressIndicator(
              key: ValueKey("camera-loading"),
            ),
          )
              : controller.isVideo.value
              ? controller.isVideoInitialized.value
              ? AspectRatio(
            key: ValueKey("video-${media.path}"),
            aspectRatio: controller.videoController!.value.aspectRatio,
            child: VideoPlayer(controller.videoController!),
          )
              : CircularProgressIndicator(key: ValueKey("loading"))
              : Image.file(
            File(media.path),
            key: ValueKey("image-${media.path}"),
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.contain,
          ),
        );
      }),
      bottomNavigationBar: Obx(() => CameraControlBar(
        isVideoMode: controller.isVideoMode.value,
        isRecording: controller.isRecording.value,
        onCapturePressed: controller.captureMedia,
        onGalleryPressed: controller.pickImageOrVideo,
        onToggleMode: controller.toggleMode,
      )),
    );
  }
}