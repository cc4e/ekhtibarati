// ignore_for_file: unnecessary_to_list_in_spreads, use_super_parameters

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sidebar_controller.dart';
import '../models/teacher_model.dart';

class SidebarSheet extends StatelessWidget {
  SidebarSheet({Key? key}) : super(key: key);

  final SidebarController _controller = Get.find<SidebarController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'القائمة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              if (_controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (_controller.teachers.isEmpty) {
                return const Center(child: Text('لا توجد بيانات'));
              }

              return ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const Text(
                    'الأساتذة المساهمين',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ..._controller.teachers.map((t) => _teacherCard(t)).toList(),
                  const SizedBox(height: 20),
                  const Text(
                    'المطورون',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _developerInfo(),
                  const SizedBox(height: 20),
                  const Text(
                    'سياسة الخصوصية',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _privacyPolicy(context),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('إغلاق'),
                  ),
                  const SizedBox(height: 12),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _teacherCard(TeacherModel teacher) {
    return Card(
      child: ListTile(
        title: Text(teacher.name),
        subtitle: Text(teacher.subject),
        leading: const Icon(Icons.person),
      ),
    );
  }

  Widget _developerInfo() {
    return Card(
      child: ListTile(
        title: const Text('زين العابدين'),
        subtitle: const Text('Software Engineer / Developer'),
        leading: const Icon(Icons.code),
      ),
    );
  }

  Widget _privacyPolicy(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text('اطلع على سياسة الخصوصية'),
        leading: const Icon(Icons.privacy_tip),
        onTap: () {
          Get.snackbar('سياسة الخصوصية', 'هذه مجرد صفحة نموذجية');
        },
      ),
    );
  }
}
