import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/utils/permissions.dart';

class AvatarPicker extends StatefulWidget {
  final Function(File?) onImageSelected;

  const AvatarPicker({super.key, required this.onImageSelected});

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  File? imageFile;

  Future<void> pickImage(ImageSource source) async {
    bool allowed = false;

    if (source == ImageSource.camera) {
      allowed = await AppPermissions.requestCamera();
    } else {
      allowed = await AppPermissions.requestGallery();
    }

    if (!allowed) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Permissão negada!")),
        );
      }
      return;
    }

    final picked = await ImagePicker().pickImage(source: source);
    if (picked == null) return;

    setState(() {
      imageFile = File(picked.path);
    });

    widget.onImageSelected(imageFile);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (_) => SizedBox(
            height: 140,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text("Tirar foto"),
                  onTap: () {
                    Navigator.pop(context);
                    pickImage(ImageSource.camera);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo),
                  title: const Text("Escolher da galeria"),
                  onTap: () {
                    Navigator.pop(context);
                    pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
        );
      },
      child: CircleAvatar(
        radius: 40,
        backgroundImage:
        imageFile != null ? FileImage(imageFile!) : null,
        child: imageFile == null
            ? const Icon(Icons.camera_alt, size: 32)
            : null,
      ),
    );
  }
}
