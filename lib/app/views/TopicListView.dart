import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/firebase_service.dart';
import 'exam_view.dart';
import 'sidebar_sheet.dart';

class TopicListView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String subjectName;

  const TopicListView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.subjectName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FirebaseService _service = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        title: Text(' مواضيع مادة $subjectName'),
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
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _service.getTopics(stageId, subjectId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('لا توجد مواضيع حالياً'));
          }

          final topics = snapshot.data!;
          return ListView.builder(
            itemCount: topics.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final topic = topics[index];
              final topicName = topic['name'] ?? '';
              final topicId = topic['id'];
              final chapterId = topic['chapterId'];

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(topicName),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Get.to(
                      () => ExamListByTopicView(
                        stageId: stageId,
                        subjectId: subjectId,
                        topicId: topicId,
                        chapterId: chapterId,
                        topicName: topicName,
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

class ExamListByTopicView extends StatelessWidget {
  final String stageId;
  final String subjectId;
  final String topicId;
  final String? chapterId;
  final String topicName;

  const ExamListByTopicView({
    Key? key,
    required this.stageId,
    required this.subjectId,
    required this.topicId,
    required this.topicName,
    this.chapterId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FirebaseService _service = FirebaseService();

    return Scaffold(
      appBar: AppBar(title: Text('اختبارات $topicName')),
      body: FutureBuilder(
        future: _service.getExams(
          stageId: stageId,
          subjectId: subjectId,
          type: 'by_topic',
          topicId: topicId,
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
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(exam.title),
                  subtitle: const Text('اضغط لعرض الامتحان'),
                  trailing: const Icon(Icons.arrow_forward_ios),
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
