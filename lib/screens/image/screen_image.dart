import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inspekta_house/screens/image/controller_image.dart';
import 'package:inspekta_house/service/processing_state.dart';

import '../../components/app_bars.dart';
import '../../components/progressbar.dart';

class ScreenImage extends StatefulWidget {
  const ScreenImage({super.key});

  @override
  State<ScreenImage> createState() => _ScreenImageState();
}

class _ScreenImageState extends State<ScreenImage> {
  late ControllerImage controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ControllerImage());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Colors.black87;
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: color,
      appBar: MyAppBar(title: "Inspekta House"),
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            switchInCurve: Curves.easeIn,
            switchOutCurve: Curves.easeOut,
            child: Obx(() {
              final state = controller.state.value;
              return switch (state) {
                Initial() =>
                  (controller.cameraController.value != null &&
                      controller.cameraController.value!.value.isInitialized)
                      ? Listener(
                        key: const ValueKey("camera-preview"),
                        onPointerDown:
                            (_) => controller.updatePointers(
                              controller.pointers.value + 1,
                            ),
                        onPointerUp:
                            (_) => controller.updatePointers(
                              controller.pointers.value - 1,
                            ),
                        child: Center(
                          child: CameraPreview(
                            controller.cameraController.value!,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onScaleStart: controller.handleScaleStart,
                              onScaleUpdate: controller.handleScaleUpdate,
                            ),
                          ),
                        ),
                      )
                      : const Center(
                        child: CircularProgressIndicator(
                          key: ValueKey("camera-loading"),
                        ),
                      ),

                MediaAvail(:final file) => _image(path: file.path),
              };
            }),
          ),
          Obx(() {
            final isProcessing =
                controller.state.value is Picked ||
                controller.state.value is Captured;
            return isProcessing
                ? Positioned.fill(child: NinjaStarProgressIndicator(size: 1.sh))
                : SizedBox.shrink();
          }),
        ],
      ),
      bottomNavigationBar: Obx(() {
        final state = controller.state.value;
        return switch (state) {
          ProcessSuccess() => ControlBarClose(
            onClose: () => controller.resetController(),
          ),
          _ => ImageControlBar(
            onToggleVideo: () => Get.offNamed("/video"),
            onCapturePressed: () => controller.captureMedia(),
            onGalleryPressed: () => controller.pickImage(),
          ),
        };
      }),
    );
  }

  Widget _image({required String path}) {
    return Image.file(
      File(path),
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      fit: BoxFit.contain,
    );
  }
}
