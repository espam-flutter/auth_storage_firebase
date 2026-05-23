import 'package:auth_storage_firebase/data/models/app_user.dart';
import 'package:auth_storage_firebase/ui/viewmodels/profile_view_model.dart';
import 'package:auth_storage_firebase/ui/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.user});

  final AppUser user;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? _lastShownError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().loadPhoto(widget.user.uid);
    });
  }

  void _showErrorIfNeeded(ProfileViewModel viewModel) {
    final message = viewModel.errorMessage;
    if (message == null || message == _lastShownError) {
      return;
    }
    _lastShownError = message;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProfileViewModel>();
    _showErrorIfNeeded(viewModel);

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              ProfileAvatar(
                photoUrl: viewModel.photoUrl,
                localBytes: viewModel.localPreviewBytes,
                isLoading: viewModel.isLoadingPhoto,
              ),
              if (viewModel.isUploading) ...[
                const SizedBox(height: 16),
                LinearProgressIndicator(value: viewModel.uploadProgress),
                const SizedBox(height: 8),
                Text(
                  'Subiendo imagen... '
                  '${((viewModel.uploadProgress ?? 0) * 100).toInt()}%',
                ),
              ],
              const SizedBox(height: 24),
              Text(
                widget.user.email,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                onPressed: viewModel.isUploading
                    ? null
                    : () => _showImageSourceSheet(context),
                icon: const Icon(Icons.photo_camera_outlined),
                label: const Text('Cambiar foto de perfil'),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: viewModel.isUploading
                    ? null
                    : () => context.read<ProfileViewModel>().signOut(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                ),
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showImageSourceSheet(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Galería'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Cámara'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
          ],
        ),
      ),
    );

    if (source == null || !context.mounted) {
      return;
    }

    await context.read<ProfileViewModel>().pickAndUpload(
      user: widget.user,
      source: source,
    );
  }
}
