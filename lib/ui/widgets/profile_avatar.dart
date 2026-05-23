import 'dart:typed_data';

import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.photoUrl,
    this.localBytes,
    this.isLoading = false,
    this.radius = 64,
  });

  final String? photoUrl;
  final Uint8List? localBytes;
  final bool isLoading;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          backgroundImage: _resolveImage(),
          child: _resolveImage() == null
              ? Icon(
                  Icons.person,
                  size: radius,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                )
              : null,
        ),
        if (isLoading)
          SizedBox(
            width: radius * 2,
            height: radius * 2,
            child: const CircularProgressIndicator(strokeWidth: 3),
          ),
      ],
    );
  }

  ImageProvider<Object>? _resolveImage() {
    if (localBytes != null) {
      return MemoryImage(localBytes!);
    }
    final url = photoUrl;
    if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return null;
  }
}
