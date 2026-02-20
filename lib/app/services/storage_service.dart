// ignore_for_file: avoid_print, depend_on_referenced_packages

import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// تحميل صورة من Firebase Storage وتخزينها مؤقتاً داخل الجهاز
  Future<File?> getImage(String path) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$path');

      // إذا الصورة موجودة مؤقتًا بالفعل، لا نعيد تحميلها
      if (await file.exists()) return file;

      // تحميل الصورة من Firebase Storage
      final ref = _storage.ref().child(path);
      final url = await ref.getDownloadURL();

      // تحميل الملف من الرابط
      final response = await http.get(Uri.parse(url));
      await file.create(recursive: true);
      await file.writeAsBytes(response.bodyBytes);

      return file;
    } catch (e) {
      print('Error fetching image: $e');
      return null;
    }
  }

  /// حذف الصورة المؤقتة من الجهاز
  Future<void> deleteImage(String path) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$path');
      if (await file.exists()) {
        await file.delete();
        print('Image deleted: $path');
      }
    } catch (e) {
      print('Error deleting image: $e');
    }
  }

  /// مسح جميع الصور المؤقتة
  Future<void> clearAllTempImages() async {
    try {
      final tempDir = await getTemporaryDirectory();
      final files = tempDir.listSync();
      for (var f in files) {
        if (f is File) await f.delete();
      }
      print('All temp images deleted');
    } catch (e) {
      print('Error clearing temp images: $e');
    }
  }
}
