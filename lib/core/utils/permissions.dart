import 'package:permission_handler/permission_handler.dart';

class AppPermissions {
  static Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestGallery() async {
    // Para Android 13+ usa Permission.photos
    // Para Android 12- usa storage
    var status = await Permission.photos.request();

    if (status.isDenied || status.isPermanentlyDenied) {
      status = await Permission.storage.request();
    }

    return status.isGranted;
  }
}
