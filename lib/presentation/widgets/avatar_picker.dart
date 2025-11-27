import 'package:flutter/material.dart';

class AvatarPicker extends StatelessWidget {
  final VoidCallback? onTap;
  const AvatarPicker({Key? key, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: const CircleAvatar(radius: 36, child: Icon(Icons.camera_alt)),
    );
  }
}
