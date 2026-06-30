import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin AddPetScreenActionsMixin<T extends StatefulWidget> on State<T> {
  void onSkip() => Get.back();

  void onPickPhoto() {}

  void onSavePet() {}
}
