import 'package:camera/camera.dart' as cm;
import 'package:image_picker/image_picker.dart' as picker;

sealed class ImageProcessingState {}

class Initial extends ImageProcessingState {}

class Captured extends ImageProcessingState {
  final picker.XFile? picked;
  final cm.XFile? camera;

  Captured({this.picked, this.camera});
}

class Processing extends ImageProcessingState {}

class ProcessSuccess extends ImageProcessingState {

}
