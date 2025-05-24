import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:inspekta_house/service/processing_state.dart';


class ControllerImage extends GetxController with WidgetsBindingObserver {

  final ImagePicker picker = ImagePicker();

  final state = Rx<ImageProcessingState>(Initial());

  Rx<CameraController?> cameraController = Rx<CameraController?>(null);

  List<CameraDescription> cameras = [];

  final RxDouble minAvailableZoom = 1.0.obs;
  final RxDouble maxAvailableZoom = 1.0.obs;
  final RxDouble currentScale = 1.0.obs;
  final RxDouble baseScale = 1.0.obs;
  final RxInt pointers = 0.obs;

  Future<void> _pauseCamera() async {
    final cam = cameraController.value;

    if (cam != null && cam.value.isInitialized && cam.value.isStreamingImages) {
      try {
        await cam.pausePreview();
        debugPrint("Camera preview paused.");
      } catch (e) {
        debugPrint("Failed to pause camera: $e");
      }
    } else {
      debugPrint("Camera not ready or already paused.");
    }
  }

  Future<void> _resumeCamera() async {
    final cam = cameraController.value;
    if (cam != null && cam.value.isInitialized && !cam.value.isStreamingImages) {
      await cam.resumePreview();
      debugPrint("Camera preview resumed.");
    } else {
      debugPrint("Camera not ready, reinitializing...");
      await initializeCamera(description: cam?.description);
    }
  }
  void pickImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1080,
    );

    if (image != null) {
      state.value = Picked(file: image);
      _pauseCamera();
      await _processMedia(image);
    }
  }

  Future<void> _processMedia(XFile media) async {
    // Process and replace media
    final base64Media = await convertXFileToBase64(media);
    final XFile? processed = await processImage(base64Media);

    if (processed != null) {
      state.value = ProcessSuccess(file: processed);
    } else {
      Get.snackbar("Error", "Failed to process media.");
    }
  }

  Future<String> convertXFileToBase64(XFile file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    initializeCamera();
  }

  @override
  void onClose() {
    cameraController.value?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? camController = cameraController.value;
    if (camController == null || !camController.value.isInitialized) {
      return;
    }
    if (state == AppLifecycleState.inactive) {
      camController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      initializeCamera(description: camController.description);
    }
  }

  Future<void> initializeCamera({CameraDescription? description}) async {
    try {
      if (cameras.isEmpty) {
        cameras = await availableCameras();
      }
      final CameraDescription cameraDescription = description ?? cameras.first;
      final controller = CameraController(
        cameraDescription,
        ResolutionPreset.medium,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await controller.initialize();
      cameraController.value = controller;


      controller.addListener(() {
        if (controller.value.hasError) {
          Get.snackbar(
            'Camera Error',
            controller.value.errorDescription ?? 'Unknown error',
          );
        }
        update();
      });

      await controller.initialize();
      minAvailableZoom.value = await controller.getMinZoomLevel();
      maxAvailableZoom.value = await controller.getMaxZoomLevel();
    } on CameraException catch (e) {
      _handleCameraException(e);
    }
  }

  void _handleCameraException(CameraException e) {
    String message;
    switch (e.code) {
      case 'CameraAccessDenied':
        message = 'You have denied camera access.';
        break;
      case 'CameraAccessDeniedWithoutPrompt':
        message = 'Please go to Settings app to enable camera access.';
        break;
      case 'CameraAccessRestricted':
        message = 'Camera access is restricted.';
        break;
      default:
        message = 'Error: ${e.code}\n${e.description}';
    }
    Get.snackbar('Camera Error', message);
  }

  Future<void> captureMedia() async {
    final CameraController? camController = cameraController.value;
    if (camController == null || !camController.value.isInitialized) {
      Get.snackbar('Error', 'Select a camera first.');
      return;
    }

    try {
      if (camController.value.isTakingPicture) return;
      final XFile file = await camController.takePicture();
      state.value = Captured(file: file); // file captured
      await _processMedia(file);
      _pauseCamera();
    } on CameraException catch (e) {
      _resumeCamera();
      _handleCameraException(e);
    }
  }

  void handleScaleStart(ScaleStartDetails details) {
    baseScale.value = currentScale.value;
  }

  Future<void> handleScaleUpdate(ScaleUpdateDetails details) async {
    if (cameraController.value == null || pointers.value != 2) return;
    currentScale.value = (baseScale.value * details.scale).clamp(
      minAvailableZoom.value,
      maxAvailableZoom.value,
    );
    await cameraController.value!.setZoomLevel(currentScale.value);
  }

  void updatePointers(int count) {
    pointers.value = count;
  }

  Future<void> resetController() async {
    debugPrint("Resetting camera view...");

    // If camera is disposed or not initialized, reinitialize it
    if (cameraController.value == null || !cameraController.value!.value.isInitialized) {
      await initializeCamera();
    } else {
      await _resumeCamera();
    }

    state.value = Initial();
    update();
  }
  String imageUrl =
      "https://serverless.roboflow.com/my-first-project-wiyoz/5?format=image&api_key=ExePW7KXBMy2JYpyPAFg&labels=true";

  Future<XFile?> processImage(String base64Body) async {
    final url = Uri.parse(imageUrl);
    final response = await http.post(
      url,
      body: base64Body,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded', // or as your API requires
      },
    );

    if (response.statusCode == 200 &&
        response.headers['content-type'] == 'image/jpeg') {
      // Save response bytes to a temporary file
      final tempDir = Directory.systemTemp;
      final file = await File('${tempDir.path}/processed.jpg').writeAsBytes(response.bodyBytes);
      return XFile(file.path);
    } else {
      print('Failed to load image');
      return null;
    }
  }
}
