import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_module/presentation_export.dart';
import 'package:vida_clinic_app/presentation/home_page.dart';

class AppRoutes {
  AppRoutes._();

  static List<GetPage<dynamic>> routes = [
    GetPage(name: '/', page: HomePage.new),
    GetPage(name: '/home', page: HomePage.new),
    GetPage(
      name: '/patients',
      page: () => const PatientHomePage(),
    ),
    GetPage(
      name: '/patient/detail',
      page: () {
        final raw = Get.arguments;
        final id = raw is int ? raw : int.tryParse('$raw');
        if (id == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('VidaClinic')),
            body: const Center(
              child: Text('Não foi possível abrir o paciente.'),
            ),
          );
        }
        return PatientDetailPage(patientId: id);
      },
    ),
  ];
}
