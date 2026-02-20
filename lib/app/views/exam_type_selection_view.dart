// ignore_for_file: use_super_parameters
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sidebar_controller.dart';
import 'sidebar_sheet.dart';
import 'exam_list_view.dart';
import 'chapter_list_view.dart'; // لعرض الفصول
import 'TopicListView.dart'; // لعرض المواضيع

class ExamTypeSelectionView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String subjectName;

  const ExamTypeSelectionView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.subjectName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final SidebarController sidebarController = Get.find<SidebarController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('أنواع الاختبارات - $subjectName'),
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
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 30),

            // 🔹 الامتحانات الشاملة
            _buildExamTypeButton(
              title: ' الامتحانات الشاملة',
              color: Colors.blueAccent,
              onTap: () {
                Get.to(
                  () => ExamListView(
                    stageId: stageId,
                    subjectId: subjectId,
                    examType: 'comprehensive',
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // 🔹 حسب الفصول
            _buildExamTypeButton(
              title: ' حسب الفصول',
              color: Colors.green,
              onTap: () {
                Get.to(
                  () => ChapterListView(
                    stageId: stageId,
                    subjectId: subjectId,
                    subjectName: subjectName,
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // 🔹 حسب المواضيع
            _buildExamTypeButton(
              title: ' حسب المواضيع',
              color: Colors.orange,
              onTap: () {
                Get.to(
                  () => TopicListView(
                    stageId: stageId,
                    subjectId: subjectId,
                    subjectName: subjectName,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamTypeButton({
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 20),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      onPressed: onTap,
      child: Text(title),
    );
  }
}
