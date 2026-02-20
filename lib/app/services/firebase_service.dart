// ignore_for_file: unnecessary_cast

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/stage_model.dart';
import '../models/subject_model.dart';
import '../models/exam_model.dart';
import '../models/teacher_model.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;

  // 🔹 جلب المراحل
  Future<List<StageModel>> getStages() async {
    final snapshot = await _db.collection('stages').get();
    return snapshot.docs
        .map(
          (doc) =>
              StageModel.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  // 🔹 جلب المواد لكل مرحلة
  Future<List<SubjectModel>> getSubjects(String stageId) async {
    final snapshot = await _db.collection('stages/$stageId/subjects').get();
    return snapshot.docs
        .map(
          (doc) =>
              SubjectModel.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  // 🔹 جلب الفصول (by_chapter)
  Future<List<Map<String, dynamic>>> getChapters(
    String stageId,
    String subjectId,
  ) async {
    final snapshot = await _db
        .collection(
          'stages/$stageId/subjects/$subjectId/exams/by_chapter/chapters',
        )
        .get();
    return snapshot.docs.map((d) => {'id': d.id, ...d.data()}).toList();
  }

  // 🔹 جلب المواضيع (يدعم وجودها داخل فصول)
  Future<List<Map<String, dynamic>>> getTopics(
    String stageId,
    String subjectId,
  ) async {
    final parentSnap = await _db
        .collection('stages/$stageId/subjects/$subjectId/exams/by_topic/topics')
        .get();

    final List<Map<String, dynamic>> out = [];

    for (final doc in parentSnap.docs) {
      final subTopicsSnap = await _db
          .collection(
            'stages/$stageId/subjects/$subjectId/exams/by_topic/topics/${doc.id}/topics',
          )
          .get();

      if (subTopicsSnap.docs.isNotEmpty) {
        for (final t in subTopicsSnap.docs) {
          final data = t.data() as Map<String, dynamic>;
          out.add({
            'id': t.id,
            'name': data['name'] ?? '',
            'chapterId': doc.id,
          });
        }
      } else {
        final data = doc.data() as Map<String, dynamic>;
        out.add({'id': doc.id, 'name': data['name'] ?? '', 'chapterId': null});
      }
    }

    return out;
  }

  // 🔹 جلب الامتحانات لأي نوع (comprehensive / chapter / topic)
  Future<List<ExamModel>> getExams({
    required String stageId,
    required String subjectId,
    required String type,
    String? chapterId,
    String? topicId,
  }) async {
    CollectionReference ref;

    if (type == 'comprehensive') {
      ref = _db.collection(
        'stages/$stageId/subjects/$subjectId/exams/comprehensive/exams',
      );
    } else if (type == 'by_chapter') {
      ref = _db.collection(
        'stages/$stageId/subjects/$subjectId/exams/by_chapter/chapters/$chapterId/exams',
      );
    } else {
      if (chapterId != null && chapterId.isNotEmpty) {
        ref = _db.collection(
          'stages/$stageId/subjects/$subjectId/exams/by_topic/topics/$chapterId/topics/$topicId/exams',
        );
      } else {
        ref = _db.collection(
          'stages/$stageId/subjects/$subjectId/exams/by_topic/topics/$topicId/exams',
        );
      }
    }

    final snapshot = await ref.get();
    return snapshot.docs
        .map(
          (doc) =>
              ExamModel.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  // 🔹 جلب الأساتذة
  Future<List<TeacherModel>> getTeachers() async {
    final snapshot = await _db.collection('teachers').get();
    return snapshot.docs
        .map(
          (doc) =>
              TeacherModel.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }
}
