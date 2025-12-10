import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class PickedFile {
  final String name;
  final String? path;

  PickedFile({required this.name, this.path});
}

class FilePickerService {
  FilePickerService._privateConstructor();
  static final FilePickerService instance =
  FilePickerService._privateConstructor();

  /// Pick file(s) with permission handling
  Future<PickedFile?> pickFile({
    bool allowMultiple = false,
    List<String>? allowedExtensions,
  }) async {
    final granted = await _requestPermissions();
    if (!granted) {
      print("Permission not granted");
      return null;
    }

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: allowMultiple,
        type: allowedExtensions != null ? FileType.custom : FileType.any,
        allowedExtensions: allowedExtensions,
      );

      if (result != null && result.files.isNotEmpty) {
        final picked = result.files.single;
        return PickedFile(
          name: picked.name,
          path: picked.path,
        );
      } else {
        print("User cancelled or no file selected");
        return null;
      }
    } catch (e) {
      print("Error picking file: $e");
      return null;
    }
  }

  /// Handle runtime permissions for Android + iOS
  Future<bool> _requestPermissions() async {
    // Android: storage + media (API 33+)
    // iOS: photos
    final statuses = await [
      Permission.storage,
      Permission.photos,
      Permission.videos,
      Permission.audio,
    ].request();

    // return true if at least one relevant permission is granted
    return statuses.values.any((status) => status.isGranted);
  }
}



