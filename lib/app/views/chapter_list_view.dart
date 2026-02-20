// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/firebase_service.dart';
import 'exam_view.dart';
import 'sidebar_sheet.dart';

class ChapterListView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String subjectName;

  const ChapterListView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.subjectName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FirebaseService _service = FirebaseService();

    return Scaffold(
      appBar: AppBar(title: Text(' فصول مادة $subjectName')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _service.getChapters(stageId, subjectId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('لا توجد فصول حالياً'));
          }

          final chapters = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chapters.length,
            itemBuilder: (context, index) {
              final chapter = chapters[index];
              final chapterName = chapter['name'] ?? '';
              final chapterId = chapter['id'];

              return Card(
                child: ListTile(
                  title: Text(chapterName),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Get.to(
                      () => ExamListByChapterView(
                        stageId: stageId,
                        subjectId: subjectId,
                        chapterId: chapterId,
                        chapterName: chapterName,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ExamListByChapterView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String chapterId;
  final String chapterName;

  const ExamListByChapterView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.chapterId,
    required this.chapterName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FirebaseService _service = FirebaseService();

    return Scaffold(
      appBar: AppBar(title: Text('اختبارات $chapterName')),
      body: FutureBuilder(
        future: _service.getExams(
          stageId: stageId,
          subjectId: subjectId,
          type: 'by_chapter',
          chapterId: chapterId,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('لا توجد اختبارات حالياً'));
          }

          final exams = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return Card(
                child: ListTile(
                  title: Text(exam.title),
                  subtitle: const Text('اضغط لعرض الامتحان'),
                  onTap: () => Get.to(
                    () => ExamView(
                      examImageUrl: exam.imageUrl,
                      answerUrl: exam.answerUrl,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
