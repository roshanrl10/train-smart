import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/injection/injection_container.dart';
import '../../data/repositories/network_analysis_repository.dart';

class AnalysisPage extends StatefulWidget {
  final String? skillId;
  const AnalysisPage({super.key, this.skillId});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {
  File? _videoFile;
  VideoPlayerController? _videoController;
  bool _isAnalyzing = false;
  String? _analysisResult;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickVideo(ImageSource source) async {
    final XFile? video = await _picker.pickVideo(source: source);
    if (video != null) {
      final file = File(video.path);
      setState(() {
        _videoFile = file;
        _isAnalyzing = false;
        _analysisResult = null;
      });
      _initializeVideo(file);
    }
  }

  Future<void> _initializeVideo(File file) async {
    _videoController?.dispose();
    _videoController = VideoPlayerController.file(file);
    await _videoController!.initialize();
    setState(() {});
  }

  Future<void> _startAnalysis() async {
    if (_videoFile == null) return;
    
    setState(() {
      _isAnalyzing = true;
      _analysisResult = null;
    });

    try {
      // Logic ID should ideally come from the selected skill. 
      // For now, we default to 'ankle_angle_check' (Sole Trap) or pass it via constructor if we came from a specific skill.
      // But AnalysisPage is currently generic. Let's assume a default or ask user to select?
      // For "Upload Your Try" flow, we can pass it.
      // For generic "Game Analysis", we might use 'default'.
      
      // Use the passed skillId (which we assume maps to logic, e.g. from the repository)
      // Ideally: skill = repo.getSkill(widget.skillId); logic = skill.cvTrackingLogic
      // For this hackathon/demo, let's map it or pass it. 
      // If widget.skillId is null, use default.
      String logicId = 'default';
      if (widget.skillId != null) {
         // Quick mapping or fetch. Let's just use what we have if it matches known logic, else default.
         // In a perfect world, we fetch the skill first.
         // Let's assume the ID passed *is* the logic ID for simplicity in this turn, or we update the Router to pass the logic.
         // Actually, let's fetch the skill to get the logic if ID is present.
         // But we are inside _startAnalysis.
         logicId = widget.skillId == 'control_001' ? 'ankle_angle_check' : 'default'; // Example fallback
         // Better: The user asked for specific skills.
      }

      final result = await getIt<AnalysisRepository>().analyzeGameplay(_videoFile!, widget.skillId ?? 'ankle_angle_check');

      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _analysisResult = result;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _analysisResult = "Error: $e";
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Analysis failed: $e')));
      }
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Game Analysis'),
        leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/'),
          ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_videoFile == null)
              _buildUploadPlaceholder()
            else
              _buildVideoPreview(),

            const SizedBox(height: 32),

            if (_videoFile != null && !_isAnalyzing && _analysisResult == null)
              ElevatedButton(
                onPressed: _startAnalysis,
                child: const Text('Analyze Gameplay'),
              ),
            
            if (_isAnalyzing)
               const Column(
                 children: [
                   CircularProgressIndicator(),
                   SizedBox(height: 16),
                   Text('AI is analyzing your movements...'),
                 ],
               ),

            if (_analysisResult != null)
              _buildAnalysisResult(),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadPlaceholder() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24, style: BorderStyle.solid),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_upload_outlined, size: 64, color: Colors.white54),
          const SizedBox(height: 16),
          Text(
            'Upload Game Footage',
            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Analyze your skills and find mistakes',
            style: TextStyle(color: Colors.white54),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.video_library),
                label: const Text('Gallery'),
                onPressed: () => _pickVideo(ImageSource.gallery),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white10,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text('Record'),
                onPressed: () => _pickVideo(ImageSource.camera),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildVideoPreview() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: _videoController?.value.aspectRatio ?? 16/9,
          child: _videoController != null && _videoController!.value.isInitialized
            ? VideoPlayer(_videoController!)
            : const Center(child: CircularProgressIndicator()),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () {
            setState(() {
              _videoFile = null;
              _videoController?.dispose();
              _videoController = null;
              _analysisResult = null;
            });
          },
          icon: const Icon(Icons.delete, color: Colors.red),
          label: const Text('Remove Video', style: TextStyle(color: Colors.red)),
        )
      ],
    );
  }
  
  Widget _buildAnalysisResult() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
             children: [
               const Icon(Icons.check_circle, color: Colors.green),
               const SizedBox(width: 12),
               Text(
                 'Analysis Complete',
                 style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
               ),
             ],
           ),
           const Divider(height: 32),
           Text(
             _analysisResult!,
             style: const TextStyle(fontSize: 16, height: 1.5),
           ),
           const SizedBox(height: 16),
           ElevatedButton(
             onPressed: () {
               // Navigate to recommended skill
               context.push('/skills-curriculum');
             }, 
             style: ElevatedButton.styleFrom(
               backgroundColor: Colors.greenAccent, 
               foregroundColor: Colors.black
             ),
             child: const Text('View Recommended Training'),
           )
        ],
      ),
    );
  }
}
