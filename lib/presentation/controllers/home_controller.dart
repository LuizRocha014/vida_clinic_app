import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuModuleItemEntity {
  final String title;
  final String? subTitle;
  final String route;
  final IconData icon;

  MenuModuleItemEntity({
    required this.title,
    this.subTitle,
    required this.route,
    required this.icon,
  });
}

class HomeController extends GetxController {
  final RxList<MenuModuleItemEntity> menuitems = <MenuModuleItemEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    menuitems.assignAll([
      MenuModuleItemEntity(
        title: 'Prontuário clínico',
        subTitle: 'Pacientes e itens do prontuário (patient_module)',
        route: '/patients',
        icon: Icons.local_hospital_outlined,
      ),
    ]);
  }

  void navigateTo(String route) => Get.toNamed(route);
}
