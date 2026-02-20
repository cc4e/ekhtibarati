// ignore_for_file: unused_field, use_super_parameters

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/sidebar_controller.dart';
import 'subject_select_view.dart';
import 'sidebar_sheet.dart';

class HomeView extends StatelessWidget {
  HomeView({Key? key}) : super(key: key);

  final HomeController _homeController = Get.find<HomeController>();
  final SidebarController _sidebarController = Get.find<SidebarController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر المرحلة'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => SidebarSheet(),
            );
          },
        ),
      ),
      body: Obx(() {
        if (_homeController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_homeController.stages.isEmpty) {
          return const Center(child: Text('لا توجد مراحل متاحة'));
        }

        return ListView.builder(
          itemCount: _homeController.stages.length,
          itemBuilder: (context, index) {
            final stage = _homeController.stages[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // عند الضغط، ننتقل لصفحة اختيار المادة مع تمرير stageId
                  Get.to(() => SubjectSelectView(stageId: stage.id));
                },
                child: Text(stage.name),
              ),
            );
          },
        );
      }),
    );
  }
}
