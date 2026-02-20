import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

class ExamView extends StatelessWidget {
  final String examImageUrl;
  final String answerUrl;

  const ExamView({
    Key? key,
    required this.examImageUrl,
    required this.answerUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(' عرض الامتحان')),
      body: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _showFullScreenImage(context),
              child: CachedNetworkImage(
                imageUrl: examImageUrl,
                fit: BoxFit.contain,
                placeholder: (c, _) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (c, e, s) =>
                    const Center(child: Text('فشل تحميل الصورة')),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.link),
            label: const Text('عرض الإجابة على التليجرام'),
            onPressed: () async {
              if (await canLaunchUrl(Uri.parse(answerUrl))) {
                await launchUrl(
                  Uri.parse(answerUrl),
                  mode: LaunchMode.externalApplication,
                );
              } else {
                Get.snackbar('خطأ', 'تعذر فتح الرابط');
              }
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showFullScreenImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(8),
        child: InteractiveViewer(
          child: CachedNetworkImage(
            imageUrl: examImageUrl,
            fit: BoxFit.contain,
            placeholder: (c, _) =>
                const Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
  }
}
