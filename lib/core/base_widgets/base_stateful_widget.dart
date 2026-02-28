import 'package:flutter/material.dart';

import '../config/platform_manager.dart';
import '../config/screen_sizer.dart';
import '../config/translator.dart';
import '../theme/themer.dart';


abstract class BaseStatefulWidget extends StatefulWidget {
  const BaseStatefulWidget({super.key});

  @override
  // ignore: no_logic_in_create_state
  BaseState createState() => baseCreateState();

  BaseState baseCreateState();
}

abstract class BaseState<W extends BaseStatefulWidget> extends State<W>
    with Translator, ScreenSizer, PlatformManager, Themer {
  @override
  void didChangeDependencies() {
    initTranslator(context);
    initScreenSizer(context);
    initThemer(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return baseBuild(context);
  }

  Widget baseBuild(BuildContext context);
}
