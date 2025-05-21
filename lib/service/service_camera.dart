import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:torch_light/torch_light.dart';

class ServiceCamera {
  static final ServiceCamera _instance = ServiceCamera._internal();

  factory ServiceCamera() => _instance;

  ServiceCamera._internal();

  late final List<CameraDescription> _cameras;

  final ValueNotifier<bool> isTorchOn = ValueNotifier<bool>(false);

  /// Initialize once before app starts
  Future<void> init() async {
    // _cameras = await availableCameras();
  }

  /// Safe getter after init is called
  List<CameraDescription> get cameras => _cameras;

  /// Common default (e.g., rear)
  CameraDescription get defaultCamera => _cameras.first;

  void toggleTorch() async {
    if (isTorchOn.value) {
      // turn off
      isTorchOn.value = false;
      try {
        await TorchLight.disableTorch();
      } on Exception catch (e) {
        debugPrint("++++++++++++ TORCH ERROR +++++++++++++++");
        debugPrint(e.toString());
      }
    } else {
      // turn on
      isTorchOn.value = true;
      try {
        await TorchLight.enableTorch();
      } on Exception catch (e) {
        debugPrint("++++++++++++ TORCH ERROR +++++++++++++++");
        debugPrint(e.toString());
      }
    }
  }
}
