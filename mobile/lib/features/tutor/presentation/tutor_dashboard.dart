import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/api_constants.dart';

class TutorDashboard extends StatefulWidget {
  const TutorDashboard({super.key});

  @override
  State<TutorDashboard> createState() => _TutorDashboardState();
}

class _TutorDashboardState extends State<TutorDashboard> {
  final Dio _dio = Dio();
  final String _baseUrl = '${ApiConstants.baseUrl}/tutor';
  
  // Controllers for Upload Modal
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  bool _isUploading = false;

  void _showUploadReelModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Upload Community Reel',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Reel Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _isUploading ? null : () => _uploadReel(ctx),
              icon: _isUploading 
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) 
                  : const Icon(Icons.cloud_upload),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: const Color(0xFF00FF88),
                foregroundColor: Colors.black,
              ),
              label: Text(_isUploading ? 'Uploading...' : 'Pick Video & Upload'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _uploadReel(BuildContext modalContext) async {
    // Pick file (allow multiple false)
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: false, 
      withData: true, // Important for Web to get bytes
    );

    if (result != null) {
      PlatformFile file = result.files.first;
      
      setState(() => _isUploading = true);

      try {
        MultipartFile multipartFile;

        if (kIsWeb) {
            // On Web, use bytes
            if (file.bytes == null) throw Exception("No file data found");
            multipartFile = MultipartFile.fromBytes(
              file.bytes!, 
              filename: file.name,
            );
        } else {
           // On Mobile/Desktop, use path
           if (file.path == null) throw Exception("No file path found");
           multipartFile = await MultipartFile.fromFile(
             file.path!, 
             filename: file.name,
           );
        }

        FormData formData = FormData.fromMap({
          'file': multipartFile,
          'tutor_id': 'mock_tutor_id', 
          'title': _titleController.text,
          'description': _descController.text,
        });

        await _dio.post('$_baseUrl/upload-reel', data: formData);
        
        if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reel Uploaded Successfully!')));
            _titleController.clear();
            _descController.clear();
            Navigator.pop(modalContext); // Close modal
        }
      } catch (e) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
      } finally {
        if (mounted) setState(() => _isUploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.go('/login'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Tutor! \u{1F468}\u{200D}\u{1F3EB}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Inspire the community.',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 32),
             _buildFeatureCard(
              context,
              title: 'My Video Library',
              subtitle: 'Manage your uploads',
              icon: Icons.video_collection,
              color: const Color(0xFF6C63FF),
              onTap: () {
                // Navigate to manage reels page (future task)
                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Library Management coming soon')));
              },
            ),
            const SizedBox(height: 16),
            _buildFeatureCard(
              context,
              title: 'Community Trends',
              subtitle: 'See what\'s popular',
              icon: Icons.trending_up,
              color: const Color(0xFFFF6584),
              onTap: () {
                 context.push('/reels');
              },
            ),
            const SizedBox(height: 16),
             _buildFeatureCard(
              context,
              title: 'Global Curriculum',
              subtitle: 'View standard skills',
              icon: Icons.school_outlined,
              color: const Color(0xFF00BFA5),
              onTap: () {
                context.push('/skills-curriculum');
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showUploadReelModal(context),
        backgroundColor: const Color(0xFF00FF88),
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Upload Reel'),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          gradient: LinearGradient(
             begin: Alignment.topLeft,
             end: Alignment.bottomRight,
             colors: [
               color.withOpacity(0.2),
               color.withOpacity(0.05),
             ]
          )
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
             const Icon(Icons.arrow_forward_ios, color: Colors.white30, size: 16),
          ],
        ),
      ),
    );
  }
}
