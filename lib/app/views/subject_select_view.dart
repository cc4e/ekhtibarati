// ignore_for_file: use_super_parameters, unused_field
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subject_controller.dart';
import '../controllers/sidebar_controller.dart';
import 'sidebar_sheet.dart';
import 'exam_type_selection_view.dart';

class SubjectSelectView extends StatelessWidget {
  final String stageId;

  SubjectSelectView({Key? key, required this.stageId}) : super(key: key);

  final SubjectController _subjectController = Get.find<SubjectController>();
  final SidebarController _sidebarController = Get.find<SidebarController>();

  @override
  Widget build(BuildContext context) {
    _subjectController.loadSubjects(stageId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر المادة'),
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
        if (_subjectController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_subjectController.subjects.isEmpty) {
          return const Center(child: Text('لا توجد مواد لهذه المرحلة'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _subjectController.subjects.length,
          itemBuilder: (context, index) {
            final subject = _subjectController.subjects[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  Get.to(
                    () => ExamTypeSelectionView(
                      stageId: stageId,
                      subjectId: subject.id,
                      subjectName: subject.name,
                    ),
                  );
                },
                child: Text(subject.name),
              ),
            );
          },
        );
      }),
    );
  }
}
