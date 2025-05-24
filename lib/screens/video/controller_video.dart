// controller_video.dart
import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:http/http.dart' as http;

class ControllerVideo extends GetxController with WidgetsBindingObserver {
  final apiKey = 'ExePW7KXBMy2JYpyPAFg';
  final modelId = 'my-first-project-wiyoz';
  final modelVersion = '5';

  final ImagePicker picker = ImagePicker();
  final Rx<CameraController?> cameraController = Rx<CameraController?>(null);
  final Rx<XFile?> pickedMedia = Rx<XFile?>(null);
  final RxBool isRecording = false.obs;
  final RxBool isCameraInitialized = false.obs;
  final RxBool isProcessing = false.obs;
  final RxBool isVideoInitialized = false.obs;

  final predictionsByTime = <double, List<Map<String, dynamic>>>{}.obs;
  double videoWidth = 0;
  double videoHeight = 0;

  VideoPlayerController? videoController;
  List<CameraDescription> cameras = [];

  @override
  void onReady() {
    super.onReady();
    WidgetsBinding.instance.addObserver(this);
    initializeCamera();
  }

  @override
  void onClose() {
    cameraController.value?.dispose();
    disposeVideo();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final cam = cameraController.value;
    if (cam == null || !cam.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      cam.dispose();
    } else if (state == AppLifecycleState.resumed) {
      initializeCamera(description: cam.description);
    }
  }

  Future<void> initializeCamera({CameraDescription? description}) async {
    try {
      if (cameras.isEmpty) cameras = await availableCameras();
      final CameraDescription cameraDescription = description ?? cameras.first;
      final controller = CameraController(cameraDescription, ResolutionPreset.medium, enableAudio: false);
      cameraController.value = controller;
      await controller.initialize();
      isCameraInitialized.value = true;
    } catch (e) {
      Get.snackbar('Camera Error', e.toString());
    }
  }

  Future<void> startRecording() async {
    final cam = cameraController.value;
    if (cam == null || !cam.value.isInitialized) return;
    try {
      await cam.startVideoRecording();
      isRecording.value = true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to start recording.');
    }
  }

  Future<void> stopRecording() async {
    final cam = cameraController.value;
    if (cam == null || !cam.value.isRecordingVideo) return;
    try {
      final XFile file = await cam.stopVideoRecording();
      isRecording.value = false;
      pickedMedia.value = file;
      await _loadLocalVideo(file);
    } catch (e) {
      Get.snackbar('Error', 'Failed to stop recording.');
    }
  }

  Future<void> pickVideoFromGallery() async {
    final XFile? file = await picker.pickVideo(source: ImageSource.gallery);
    if (file != null) {
      pickedMedia.value = file;
      await _loadLocalVideo(file);
    }
  }

  Future<void> _loadLocalVideo(XFile file) async {
    try {
      disposeVideo();
      videoController = VideoPlayerController.file(
        File(file.path)
      );
      await videoController!.initialize();
      videoController!.play();
      videoWidth = videoController!.value.size.width;
      videoHeight = videoController!.value.size.height;
      isVideoInitialized.value = true;
      await _sendVideoToRoboflow(file);
    } catch (e) {
      Get.snackbar('Playback Error', 'Could not play the selected video.');
    }
  }

  Future<void> _sendVideoToRoboflow(XFile file) async {
    isProcessing.value = true;

    final res = await http.post(
      Uri.parse('https://detect.roboflow.com/$modelId/$modelVersion?api_key=$apiKey'),
      headers: {'Content-Type': 'application/octet-stream'},
      body: await file.readAsBytes(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      for (var item in json[modelId] ?? []) {
        final time = double.tryParse(item['time'].toString()) ?? 0;
        predictionsByTime[time] = List<Map<String, dynamic>>.from(item['predictions']);
      }
    } else {
      Get.snackbar('Inference Failed', 'Could not get results from Roboflow');
    }

    isProcessing.value = false;
  }

  List<Map<String, dynamic>> getPredictionsForTime(double time) {
    double closest = predictionsByTime.keys.fold<double>(0, (a, b) => (b - time).abs() < (a - time).abs() ? b : a);
    return predictionsByTime[closest] ?? [];
  }

  void disposeVideo() {
    videoController?.dispose();
    videoController = null;
    isVideoInitialized.value = false;
  }

  Future<void> reset() async {
    disposeVideo();
    pickedMedia.value = null;
    predictionsByTime.clear();
    isVideoInitialized.value = false;
    await initializeCamera();
  }
}
