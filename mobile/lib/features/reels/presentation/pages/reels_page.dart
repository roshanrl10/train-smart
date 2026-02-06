import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  final Dio _dio = Dio();
  List<dynamic> _reels = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchReels();
  }

  Future<void> _fetchReels() async {
    try {
      final response = await _dio.get('${ApiConstants.baseUrl}/tutor/reels');
      if (mounted) {
        setState(() {
          _reels = response.data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to load reels: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Training Reels', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go('/learner'), // Go back to dashboard depending on role? For now learner
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : _reels.isEmpty 
          ? const Center(child: Text('No reels yet. Be the first to upload!', style: TextStyle(color: Colors.white)))
          : PageView.builder(
              scrollDirection: Axis.vertical,
              itemCount: _reels.length,
              itemBuilder: (context, index) {
                final reel = _reels[index];
                final videoPath = reel['video_path'];
                // Construct full URL
                // video_path is /uploads/filename.mp4
                final fullUrl = '${ApiConstants.serverUrl}$videoPath';
                
                return ReelItem(
                  videoUrl: fullUrl, 
                  title: reel['title'] ?? 'Untitled',
                  description: reel['description'] ?? '',
                  tutorName: reel['tutor_id'] is Map ? reel['tutor_id']['name'] : 'Tutor',
                );
              },
            ),
    );
  }
}

class ReelItem extends StatefulWidget {
  final String videoUrl;
  final String title;
  final String description;
  final String tutorName;

  const ReelItem({
    super.key, 
    required this.videoUrl, 
    required this.title,
    required this.description,
    required this.tutorName,
  });

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _controller;
  bool _initialized = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        if (mounted) {
          setState(() {
            _initialized = true;
            _controller.setLooping(true);
            _controller.play(); 
          });
        }
      }).catchError((error) {
         debugPrint("Video Error: $error");
         if (mounted) setState(() => _error = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_error) {
       return const Center(child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Icon(Icons.error_outline, color: Colors.red, size: 40),
           SizedBox(height: 10),
           Text('Could not play video', style: TextStyle(color: Colors.white)),
         ],
       ));
    }

    if (!_initialized) {
      return const Center(child: CircularProgressIndicator(color: Colors.greenAccent));
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video
        GestureDetector(
          onTap: () {
            if (_controller.value.isPlaying) {
              _controller.pause();
            } else {
              _controller.play();
            }
            setState(() {}); // Update play/pause icon if we had one
          },
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _controller.value.size.width,
              height: _controller.value.size.height,
              child: VideoPlayer(_controller),
            ),
          ),
        ),
        
        // Gradient Overlay
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.3), Colors.transparent, Colors.black.withOpacity(0.8)],
                 begin: Alignment.topCenter,
                 end: Alignment.bottomCenter,
                 stops: const [0.0, 0.6, 1.0],
              ),
            ),
          ),
        ),

        // Info & Actions
        Positioned(
          bottom: 40,
          left: 20,
          right: 80, // Leave space for actions
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                 const CircleAvatar(
                   radius: 16,
                   backgroundColor: Colors.white24,
                   child: Icon(Icons.person, color: Colors.white, size: 20),
                 ),
                 const SizedBox(width: 10),
                 Text(
                   widget.tutorName,
                   style: GoogleFonts.outfit(
                     color: Colors.white,
                     fontWeight: FontWeight.bold,
                     fontSize: 16,
                   ),
                 ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                style: GoogleFonts.outfit(
                     color: Colors.white,
                     fontWeight: FontWeight.w600,
                     fontSize: 16,
                ),
              ),
              if (widget.description.isNotEmpty) ...[
                const SizedBox(height: 4),
                 Text(
                   widget.description,
                    style: GoogleFonts.outfit(color: Colors.white70, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                 ),
              ],
            ],
          ),
        ),
        
        // Sidebar Actions
        Positioned(
          bottom: 40,
          right: 20,
          child: Column(
            children: [
              _buildAction(Icons.favorite_border, 'Like'),
              const SizedBox(height: 20),
              _buildAction(Icons.comment, '0'),
              const SizedBox(height: 20),
              _buildAction(Icons.share, 'Share'),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildAction(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
