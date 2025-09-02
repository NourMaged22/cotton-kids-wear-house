import 'package:cotton_kids_wear_house/core/localization/changelocal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DropDownMenuLang extends GetView<LocaleController> {
  const DropDownMenuLang({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
            icon: Icon(Icons.more_vert,size: 35,
            color: Colors.grey[525],), // three dots
            onSelected: (value) {
              controller.changeLang(value);
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'en',
                child: Text('English'),
              ),
              PopupMenuItem(
                value: 'ar',
                child: Text('العربية'),
                ),
            ]);
  }
}