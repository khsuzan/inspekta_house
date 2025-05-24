import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'button.dart';

/// ****************************************************************************
/// Scan screen app bar
/// ****************************************************************************
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const MyAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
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
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: theme.onPrimary,
              ),
            ),

            // Right: Flashlight + Menu
            Row(
              children: [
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
class ImageControlBar extends StatelessWidget {
  final VoidCallback onToggleVideo;
  final VoidCallback onCapturePressed;
  final VoidCallback onGalleryPressed;

  const ImageControlBar({
    super.key,
    required this.onToggleVideo,
    required this.onCapturePressed,
    required this.onGalleryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: Toggle to video/camera mode
            _secondaryButton(),

            // Center: Capture or record/stop
            _primaryButton(),

            // Right: Open gallery
            _galleryButton(onClick: onGalleryPressed),
          ],
        ),
      ),
    );
  }

  Widget _primaryButton() {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400, width: 4),
      ),
      child: InkWell(
        splashColor: Colors.red,
        highlightColor: Colors.red,
        onTap: onCapturePressed,
        child: SizedBox(
          width: 58.h,
          height: 58.h,
          child: Center(
            child: SvgPicture.asset("assets/camera.svg", colorFilter: color),
          ),
        ),
      ),
    );
  }

  Widget _secondaryButton() {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return GestureDetector(
      onTap: onToggleVideo,
      child: Container(
        width: 48.h,
        height: 48.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
        ),
        child: Center(
          child: SvgPicture.asset("assets/video.svg", colorFilter: color),
        ),
      ),
    );
  }

  Widget _galleryButton({required Function() onClick}) {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return GestureDetector(
      onTap: onClick,
      child: Container(
        width: 48.h,
        height: 48.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
        ),
        child: Center(
          child: SvgPicture.asset("assets/gallery.svg", colorFilter: color),
        ),
      ),
    );
  }
}

class VideoControlBar extends StatelessWidget {
  final bool isRecording;
  final VoidCallback onToggleMode; // Left button: Toggle camera/video mode
  final VoidCallback
  onCapturePressed; // Center button: Capture photo or start/stop video
  final VoidCallback onGalleryPressed; // Right button: Open gallery

  const VideoControlBar({
    super.key,
    required this.isRecording,
    required this.onToggleMode,
    required this.onCapturePressed,
    required this.onGalleryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: Toggle to video/camera mode
            _secondaryButton(),

            // Center: Capture or record/stop
            _primaryButton(),

            // Right: Open gallery
            _galleryButton(onClick: onGalleryPressed),
          ],
        ),
      ),
    );
  }

  Widget _primaryButton() {
    final color = ColorFilter.mode(
      isRecording ? Colors.red : Colors.white,
      BlendMode.srcIn,
    );
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400, width: 4),
      ),
      child: InkWell(
        splashColor: Colors.red,
        highlightColor: Colors.red,
        onTap: onCapturePressed,
        child: SizedBox(
          width: 58.h,
          height: 58.h,
          child: Center(
            child:
                isRecording
                    ? SvgPicture.asset(
                      "assets/stop.svg",
                      colorFilter: ColorFilter.mode(
                        Colors.red,
                        BlendMode.srcIn,
                      ),
                    )
                    : SvgPicture.asset("assets/video.svg", colorFilter: color),
          ),
        ),
      ),
    );
  }

  Widget _secondaryButton() {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return GestureDetector(
      onTap: onToggleMode,
      child: Container(
        width: 48.h,
        height: 48.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
        ),
        child: Center(
          child: SvgPicture.asset("assets/camera.svg", colorFilter: color),
        ),
      ),
    );
  }

  Widget _galleryButton({required Function() onClick}) {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return GestureDetector(
      onTap: onClick,
      child: Container(
        width: 48.h,
        height: 48.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
        ),
        child: Center(
          child: SvgPicture.asset("assets/gallery.svg", colorFilter: color),
        ),
      ),
    );
  }
}

class ControlBarClose extends StatelessWidget {
  final VoidCallback onClose;

  const ControlBarClose({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Center: Capture or record/stop
            _primaryButton(),
          ],
        ),
      ),
    );
  }

  Widget _primaryButton() {
    final color = ColorFilter.mode(Colors.white, BlendMode.srcIn);
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400, width: 4),
      ),
      child: InkWell(
        splashColor: Colors.red,
        highlightColor: Colors.red,
        onTap: onClose,
        child: SizedBox(
          width: 58.h,
          height: 58.h,
          child: Center(
            child: SvgPicture.asset("assets/cross.svg", colorFilter: color),
          ),
        ),
      ),
    );
  }
}
