import 'package:file_picker/file_picker.dart';
import 'dart:io';

class FilePickerService {
  /// Pick a single file
  static Future<File?> pickFile({
    List<String>? allowedExtensions,
    String? dialogTitle,
  }) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
        dialogTitle: dialogTitle,
      );

      if (result != null && result.files.single.path != null) {
        return File(result.files.single.path!);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Pick multiple files
  static Future<List<File>> pickFiles({
    List<String>? allowedExtensions,
    String? dialogTitle,
  }) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
        allowMultiple: true,
        dialogTitle: dialogTitle,
      );

      if (result != null) {
        return result.files
            .where((file) => file.path != null)
            .map((file) => File(file.path!))
            .toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Pick a PDF file
  static Future<File?> pickPDF({String? dialogTitle}) async {
    return pickFile(
      allowedExtensions: ['pdf'],
      dialogTitle: dialogTitle ?? 'Select PDF file',
    );
  }

  /// Pick an image file
  static Future<File?> pickImageFile({String? dialogTitle}) async {
    return pickFile(
      allowedExtensions: ['jpg', 'jpeg', 'png'],
      dialogTitle: dialogTitle ?? 'Select image file',
    );
  }

  /// Pick document files (PDF, DOC, DOCX)
  static Future<List<File>> pickDocuments({String? dialogTitle}) async {
    return pickFiles(
      allowedExtensions: ['pdf', 'doc', 'docx'],
      dialogTitle: dialogTitle ?? 'Select documents',
    );
  }
}



