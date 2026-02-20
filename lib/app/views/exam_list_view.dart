import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/exam_controller.dart';
import 'exam_view.dart';

class ExamListView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String examType;
  final String? chapterId;

  const ExamListView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.examType,
    this.chapterId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ExamController controller = Get.put(ExamController());

    controller.loadExams(
      stageId: stageId,
      subjectId: subjectId,
      examType: examType,
      chapterId: chapterId,
    );

    return Scaffold(
      appBar: AppBar(title: const Text(' قائمة الامتحانات')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.exams.isEmpty) {
          return const Center(child: Text('لا توجد امتحانات متاحة حالياً'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.exams.length,
          itemBuilder: (context, index) {
            final exam = controller.exams[index];
            return Card(
              child: ListTile(
                title: Text(exam.title),
                leading: CachedNetworkImage(
                  imageUrl: exam.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  placeholder: (c, _) => const CircularProgressIndicator(),
                  errorWidget: (c, e, s) =>
                      const Icon(Icons.image_not_supported),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Get.to(
                    () => ExamView(
                      examImageUrl: exam.imageUrl,
                      answerUrl: exam.answerUrl,
                    ),
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
