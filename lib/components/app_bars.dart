import 'package:flutter/material.dart';

/// ****************************************************************************
/// Scan screen app bar
/// ****************************************************************************
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: preferredSize.height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: App Name
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF212121),
              ),
            ),

            // Right: Flashlight + Menu
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.flashlight_on),
                  onPressed: () {
                    // TODO: toggle flashlight
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    // TODO: open menu
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


/// ****************************************************************************
/// Bottom bar
/// ****************************************************************************
class CameraControlBar extends StatelessWidget {
  final bool isVideoMode;
  final bool isRecording;
  final VoidCallback onToggleMode;     // Left button
  final VoidCallback onCapturePressed; // Center button
  final VoidCallback onGalleryPressed; // Right button

  const CameraControlBar({
    super.key,
    required this.isVideoMode,
    required this.isRecording,
    required this.onToggleMode,
    required this.onCapturePressed,
    required this.onGalleryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Toggle to video mode
          IconButton(
            icon: Icon(
              Icons.videocam,
              color: isVideoMode ? Colors.redAccent : Colors.white,
              size: 30,
            ),
            onPressed: onToggleMode,
          ),

          // Center: Capture or record
          GestureDetector(
            onTap: onCapturePressed,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isVideoMode
                    ? (isRecording ? Colors.red : Colors.white)
                    : Colors.white,
                border: Border.all(color: Colors.grey.shade400, width: 4),
              ),
              child: Center(
                child: Icon(
                  isVideoMode
                      ? (isRecording ? Icons.stop : Icons.fiber_manual_record)
                      : Icons.camera_alt,
                  color: isVideoMode
                      ? (isRecording ? Colors.white : Colors.red)
                      : Colors.black87,
                  size: 32,
                ),
              ),
            ),
          ),

          // Right: Open gallery
          IconButton(
            icon: const Icon(
              Icons.photo_library,
              color: Colors.white,
              size: 30,
            ),
            onPressed: onGalleryPressed,
          ),
        ],
      ),
    );
  }
}