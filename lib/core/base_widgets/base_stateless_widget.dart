import 'package:flutter/material.dart';

import '../config/platform_manager.dart';
import '../config/screen_sizer.dart';
import '../config/translator.dart';
import '../theme/themer.dart';


// ignore: must_be_immutable
abstract class BaseStatelessWidget extends StatelessWidget
    with Translator, ScreenSizer, PlatformManager, Themer {
  BaseStatelessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    initTranslator(context);
    initScreenSizer(context);
    initThemer(context);
    return baseBuild(context);
  }

  Widget baseBuild(BuildContext context);
}
