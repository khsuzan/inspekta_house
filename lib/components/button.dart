import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inspekta_house/service/service_camera.dart';

class FlashSwitch extends StatelessWidget {
  const FlashSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ServiceCamera().isTorchOn,
      builder:
          (context, value, child) => InkWell(
            onTap: ServiceCamera().toggleTorch,
            child:
                !value
                    ? SvgPicture.asset("assets/flash_off.svg")
                    : SvgPicture.asset("assets/flash.svg"),
          ),
    );
  }
}
