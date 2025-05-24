// screen_video.dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'controller_video.dart';

class ScreenVideo extends StatefulWidget {
  const ScreenVideo({super.key});

  @override
  State<ScreenVideo> createState() => _ScreenVideoState();
}

class _ScreenVideoState extends State<ScreenVideo>  {
  late ControllerVideo controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ControllerVideo());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.isCameraInitialized.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      return Scaffold(
        appBar: AppBar(
          title: const Text('Video Bounding Box Viewer'),
        ),
        body: Stack(
          children: [
            if (controller.isProcessing.value)
              const Center(child: CircularProgressIndicator())
            else if (controller.pickedMedia.value == null)
              controller.cameraController.value != null
                  ? CameraPreview(controller.cameraController.value!)
                  : const Center(child: Text("No Camera"))
            else if (controller.videoController != null &&
                  controller.videoController!.value.isInitialized)
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio:
                      controller.videoController!.value.aspectRatio,
                      child: VideoPlayer(controller.videoController!),
                    ),
                    Obx(() {
                      final time = controller.videoController!.value.position
                          .inMilliseconds /
                          1000.0;
                      final predictions = controller.getPredictionsForTime(time);
                      return Positioned.fill(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final scaleX = constraints.maxWidth / controller.videoWidth;
                            final scaleY = constraints.maxHeight / controller.videoHeight;

                            return Stack(
                              children: predictions.map((prediction) {
                                final left = (prediction['x'] - prediction['width'] / 2) * scaleX;
                                final top = (prediction['y'] - prediction['height'] / 2) * scaleY;
                                final width = prediction['width'] * scaleX;
                                final height = prediction['height'] * scaleY;

                                return Positioned(
                                  left: left,
                                  top: top,
                                  width: width,
                                  height: height,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.red, width: 2),
                                    ),
                                    child: Align(
                                      alignment: Alignment.topLeft,
                                      child: Container(
                                        color: Colors.red,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 2, horizontal: 4),
                                        child: Text(
                                          prediction['class'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      );
                    }),
                  ],
                )
              else
                const Center(child: Text("Waiting for video...")),
          ],
        ),
        floatingActionButton: Obx(() {
          final isRecording = controller.isRecording.value;
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                backgroundColor: isRecording ? Colors.red : Colors.green,
                onPressed: () {
                  isRecording
                      ? controller.stopRecording()
                      : controller.startRecording();
                },
                child: Icon(isRecording ? Icons.stop : Icons.videocam),
              ),
              const SizedBox(width: 20),
              FloatingActionButton(
                backgroundColor: Colors.blue,
                onPressed: controller.pickVideoFromGallery,
                child: const Icon(Icons.video_library),
              ),
              const SizedBox(width: 20),
              FloatingActionButton(
                backgroundColor: Colors.grey,
                onPressed: controller.reset,
                child: const Icon(Icons.refresh),
              ),
            ],
          );
        }),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      );
    });
  }
}