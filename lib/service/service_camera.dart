import 'package:camera/camera.dart';

class ServiceCamera {
  static final ServiceCamera _instance = ServiceCamera._internal();
  factory ServiceCamera() => _instance;
  ServiceCamera._internal();

  late final List<CameraDescription> _cameras;

  /// Initialize once before app starts
  Future<void> init() async {
    _cameras = await availableCameras();
  }

  /// Safe getter after init is called
  List<CameraDescription> get cameras => _cameras;

  /// Common default (e.g., rear)
  CameraDescription get defaultCamera => _cameras.first;
}