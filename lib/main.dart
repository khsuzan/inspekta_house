import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inspekta_house/screens/controller_image_scan.dart';
import 'package:inspekta_house/screens/image/controller_image.dart';
import 'package:inspekta_house/screens/image/screen_image.dart';
import 'package:inspekta_house/screens/screen_scan_root.dart';
import 'package:inspekta_house/screens/video/controller_video.dart';
import 'package:inspekta_house/screens/video/screen_video.dart';
import 'package:inspekta_house/service/service_camera.dart';
import 'package:inspekta_house/service/service_remote_config.dart';
import 'package:inspekta_house/theme.dart';

import 'firebase_options.dart';

/*============================Main Parent Widget===============================*/
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inspekta House',
      theme: MyTheme.theme,

      home: ScreenUtilInit(
        designSize: const Size(340, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        // Use builder only if you need to use library outside ScreenUtilInit context
        builder: (_, child) {
          return GetMaterialApp(
            theme: ThemeData(
              primarySwatch: Colors.blue,
              textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
            ),
            getPages: [
              GetPage(
                name: '/',
                page: () => ScreenImage(),
                binding: BindingsBuilder.put(() => ControllerImage()),
              ),
              GetPage(
                name: '/video',
                page: () => ScreenVideo(),
                binding: BindingsBuilder.put(() => ControllerVideo()),
              ),
            ],
          );
        },
      ),
    );
  }
}

/*==================================ENTRY======================================*/
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemStatusBarContrastEnforced: false,
      systemNavigationBarContrastEnforced: false,
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
    demoProjectId: "demo-inspekta-house",
  );
  final config = RemoteConfigService();
  await config.initialize();
  await ServiceCamera().init();
  runApp(const MyApp());
}
