import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inspekta_house/service/processing_state.dart';

class ControllerImageScan extends GetxController with WidgetsBindingObserver {
  // final api = Get.put(ApiService());

  final screenState = Rx<Mode>(Mode.image);
  //
  // final ImagePicker picker = ImagePicker();
  //
  // final Rxn<XFile> pickedMedia = Rxn<XFile>();
  // final RxBool isVideo = false.obs;
  // final RxBool isVideoMode = false.obs; // New: Track camera/video mode
  // final RxBool isRecording = false.obs; // New: Track recording state
  //
  // VideoPlayerController? videoController;
  // final RxBool isVideoInitialized = false.obs;
  //
  // Rx<CameraController?> cameraController = Rx<CameraController?>(null);
  // List<CameraDescription> cameras = [];
  // final RxDouble minAvailableZoom = 1.0.obs;
  // final RxDouble maxAvailableZoom = 1.0.obs;
  // final RxDouble currentScale = 1.0.obs;
  // final RxDouble baseScale = 1.0.obs;
  // final RxInt pointers = 0.obs;
  //
  // void toggleMode() {
  //   isVideoMode.value = !isVideoMode.value;
  //   // Reinitialize camera with appropriate settings
  //   if (cameraController.value != null) {
  //     initializeCamera(description: cameraController.value!.description);
  //   }
  // }
  //
  // void pickImageOrVideo() async {
  //   final XFile? media = await picker.pickMedia();
  //   if (media != null) {
  //     await processMedia(media);
  //   }
  // }
  //
  // Future<void> processMedia(XFile media) async {
  //   pickedMedia.value = media;
  //   final String extension = media.path.split('.').last.toLowerCase();
  //   isVideo.value = _isVideoExtension(extension);
  //
  //   if (isVideo.value) {
  //     await initializeVideo(media.path);
  //   } else {
  //     disposeVideo();
  //   }
  //
  //   Get.dialog(
  //     Dialog(
  //       backgroundColor: Colors.transparent,
  //       insetPadding: EdgeInsets.zero,
  //       child: SizedBox.expand(child: NinjaStarProgressIndicator(size: 1.sh)),
  //     ),
  //     barrierColor: Colors.black.withAlpha(25),
  //     barrierDismissible: false,
  //   );
  //
  //   // Process and replace media
  //   final base64Media = await convertXFileToBase64(media);
  //   final XFile? processed = await api.processImage(base64Media);
  //
  //   Get.back(); // Close dialog after API call
  //
  //   if (processed != null) {
  //     pickedMedia.value = processed;
  //     isVideo.value = false;
  //     disposeVideo();
  //   } else {
  //     Get.snackbar("Error", "Failed to process media.");
  //   }
  // }
  //
  // Future<void> initializeVideo(String path) async {
  //   disposeVideo();
  //   videoController = VideoPlayerController.file(File(path));
  //   await videoController!.initialize();
  //   videoController!.play();
  //   isVideoInitialized.value = true;
  // }
  //
  // void disposeVideo() {
  //   videoController?.dispose();
  //   videoController = null;
  //   isVideoInitialized.value = false;
  // }
  //
  // bool _isVideoExtension(String ext) {
  //   const videoExts = ['mp4', 'mov', 'avi', 'mkv', 'webm'];
  //   return videoExts.contains(ext);
  // }
  //
  // Future<String> convertXFileToBase64(XFile file) async {
  //   final bytes = await file.readAsBytes();
  //   return base64Encode(bytes);
  // }
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //   WidgetsBinding.instance.addObserver(this);
  //   initializeCamera();
  // }
  //
  // @override
  // void onClose() {
  //   cameraController.value?.dispose();
  //   disposeVideo();
  //   WidgetsBinding.instance.removeObserver(this);
  //   super.onClose();
  // }
  //
  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   final CameraController? camController = cameraController.value;
  //   if (camController == null || !camController.value.isInitialized) {
  //     return;
  //   }
  //   if (state == AppLifecycleState.inactive) {
  //     camController.dispose();
  //   } else if (state == AppLifecycleState.resumed) {
  //     initializeCamera(description: camController.description);
  //   }
  // }
  //
  // Future<void> initializeCamera({CameraDescription? description}) async {
  //   try {
  //     if (cameras.isEmpty) {
  //       cameras = await availableCameras();
  //     }
  //     final CameraDescription cameraDescription = description ?? cameras.first;
  //     final controller = CameraController(
  //       cameraDescription,
  //       ResolutionPreset.medium,
  //       enableAudio: isVideoMode.value, // Enable audio for video mode
  //       imageFormatGroup: ImageFormatGroup.jpeg,
  //     );
  //     cameraController.value = controller;
  //
  //     controller.addListener(() {
  //       if (controller.value.hasError) {
  //         Get.snackbar(
  //           'Camera Error',
  //           controller.value.errorDescription ?? 'Unknown error',
  //         );
  //       }
  //       update();
  //     });
  //
  //     await controller.initialize();
  //     minAvailableZoom.value = await controller.getMinZoomLevel();
  //     maxAvailableZoom.value = await controller.getMaxZoomLevel();
  //     update();
  //   } on CameraException catch (e) {
  //     _handleCameraException(e);
  //   }
  // }
  //
  // void _handleCameraException(CameraException e) {
  //   String message;
  //   switch (e.code) {
  //     case 'CameraAccessDenied':
  //       message = 'You have denied camera access.';
  //       break;
  //     case 'CameraAccessDeniedWithoutPrompt':
  //       message = 'Please go to Settings app to enable camera access.';
  //       break;
  //     case 'CameraAccessRestricted':
  //       message = 'Camera access is restricted.';
  //       break;
  //     default:
  //       message = 'Error: ${e.code}\n${e.description}';
  //   }
  //   Get.snackbar('Camera Error', message);
  // }
  //
  // Future<void> captureMedia() async {
  //   final CameraController? camController = cameraController.value;
  //   if (camController == null || !camController.value.isInitialized) {
  //     Get.snackbar('Error', 'Select a camera first.');
  //     return;
  //   }
  //
  //   try {
  //     if (isVideoMode.value) {
  //       if (isRecording.value) {
  //         // Stop recording
  //         final XFile video = await camController.stopVideoRecording();
  //         isRecording.value = false;
  //         await processMedia(video);
  //       } else {
  //         // Start recording
  //         await camController.prepareForVideoRecording();
  //         await camController.startVideoRecording();
  //         isRecording.value = true;
  //       }
  //     } else {
  //       if (camController.value.isTakingPicture) return;
  //       final XFile file = await camController.takePicture();
  //       await processMedia(file);
  //     }
  //     update();
  //   } on CameraException catch (e) {
  //     _handleCameraException(e);
  //   }
  // }
  //
  // void handleScaleStart(ScaleStartDetails details) {
  //   baseScale.value = currentScale.value;
  // }
  //
  // Future<void> handleScaleUpdate(ScaleUpdateDetails details) async {
  //   if (cameraController.value == null || pointers.value != 2) return;
  //   currentScale.value = (baseScale.value * details.scale).clamp(
  //     minAvailableZoom.value,
  //     maxAvailableZoom.value,
  //   );
  //   await cameraController.value!.setZoomLevel(currentScale.value);
  // }
  //
  // void updatePointers(int count) {
  //   pointers.value = count;
  // }
}
