import 'package:get/get.dart';
import '../models/subject_model.dart';
import '../services/firebase_service.dart';

class SubjectController extends GetxController {
  var subjects = <SubjectModel>[].obs;
  var isLoading = false.obs;
  final FirebaseService _service = FirebaseService();

  void loadSubjects(String examId) async {
    try {
      isLoading(true);
      final data = await _service.getSubjects(examId);
      subjects.assignAll(data);
    } finally {
      isLoading(false);
    }
  }
}
