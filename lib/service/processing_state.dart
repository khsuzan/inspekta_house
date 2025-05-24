import 'package:camera/camera.dart';

enum Mode { video, image }

sealed class ImageProcessingState {}

class Initial extends ImageProcessingState {}

class MediaAvail extends ImageProcessingState {
  final XFile file;

  MediaAvail({required this.file});
}

class Picked extends MediaAvail {
  Picked({required super.file});
}

class Captured extends MediaAvail {
  Captured({required super.file});
}

class ProcessSuccess extends MediaAvail {
  ProcessSuccess({required super.file});
}
