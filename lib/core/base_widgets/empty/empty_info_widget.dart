import 'package:flutter/material.dart';

class EmptyInfoWidget extends StatelessWidget {

  final Function() onReloadIconClicked;
  const EmptyInfoWidget({super.key, required this.onReloadIconClicked});

  @override
  Widget build(BuildContext context) {
    return emptyInfoWidget(onReloadIconClicked);
  }

  Widget emptyInfoWidget(Function() onIconClicked){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(onPressed: () => onIconClicked().call,
            icon: const Icon(Icons.refresh)),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text('فشل تحميل البيانات ...تحديث مرة أخرى'),
        )
      ],
    );
  }
}
