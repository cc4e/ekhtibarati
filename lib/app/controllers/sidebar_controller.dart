import 'package:get/get.dart';
import '../models/teacher_model.dart';
import '../services/firebase_service.dart';

class SidebarController extends GetxController {
  var teachers = <TeacherModel>[].obs;
  var isLoading = false.obs;

  final FirebaseService _service = FirebaseService();

  @override
  void onInit() {
    super.onInit();
    loadTeachers();
  }

  void loadTeachers() async {
    try {
      isLoading(true);
      final data = await _service.getTeachers(); // جلب البيانات من Firebase
      teachers.assignAll(data);
    } finally {
      isLoading(false);
    }
  }
}
