// ignore_for_file: use_super_parameters
import 'package:ekhtibarati/app/controllers/stage_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'sidebar_sheet.dart';
import 'subject_select_view.dart';

class StageSelectView extends StatelessWidget {
  StageSelectView({Key? key}) : super(key: key);

  final StageController _stageController = Get.find<StageController>();

  @override
  Widget build(BuildContext context) {
    _stageController.loadStages();

    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر المرحلة'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => SidebarSheet(),
              );
            },
          ),
        ],
      ),
      body: Obx(() {
        if (_stageController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_stageController.stages.isEmpty) {
          return const Center(child: Text('لا توجد مراحل متاحة'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _stageController.stages.length,
          itemBuilder: (context, index) {
            final stage = _stageController.stages[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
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
