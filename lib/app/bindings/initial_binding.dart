import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/subject_controller.dart';
import '../controllers/exam_controller.dart';
import '../controllers/sidebar_controller.dart';
import '../services/firebase_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<FirebaseService>(() => FirebaseService());

    // Controllers
    Get.put(HomeController());
    Get.put(SubjectController());
    Get.put(ExamController());
    Get.put(SidebarController());
  }
}
