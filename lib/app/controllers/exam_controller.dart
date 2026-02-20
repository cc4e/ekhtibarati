import 'package:get/get.dart';
import '../models/exam_model.dart';
import '../services/firebase_service.dart';

class ExamController extends GetxController {
  var exams = <ExamModel>[].obs;
  var isLoading = false.obs;
  final FirebaseService _service = FirebaseService();

  Future<void> loadExams({
    required String stageId,
    required String subjectId,
    required String examType, // "comprehensive", "by_chapter", "by_topic"
    String? chapterId,
    String? topicId,
  }) async {
    try {
      isLoading(true);

      final fetchedExams = await _service.getExams(
        stageId: stageId,
        subjectId: subjectId,
        type: examType,
        chapterId: examType == 'by_chapter' ? chapterId : null,
        topicId: examType == 'by_topic' ? topicId : null,
      );

      exams.assignAll(fetchedExams);
    } catch (e) {
      print('❌ خطأ أثناء تحميل الامتحانات: $e');
    } finally {
      isLoading(false);
    }
  }
}
