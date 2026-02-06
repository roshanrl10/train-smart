import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/injection/injection_container.dart';
import '../../domain/entities/skill.dart';
import '../../domain/repositories/skill_repository.dart';
import 'package:google_fonts/google_fonts.dart';

class SkillListPage extends StatefulWidget {
  const SkillListPage({super.key});

  @override
  State<SkillListPage> createState() => _SkillListPageState();
}

class _SkillListPageState extends State<SkillListPage> {
  late Future<List<Skill>> _skillsFuture;

  @override
  void initState() {
    super.initState();
    _skillsFuture = getIt<SkillRepository>().getSkills();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Training Curriculum'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: FutureBuilder<List<Skill>>(
        future: _skillsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No skills found.'));
          }

          final skills = snapshot.data!;
          final groupedSkills = _groupSkillsByLevel(skills);
          
          return ListView(
             padding: const EdgeInsets.all(16),
             children: [
               _buildLevelSection('Level 1: Foundation (Biometrics)', groupedSkills['Foundation'] ?? []),
               _buildLevelSection('Level 2: Atomic Skills', groupedSkills['Atomic'] ?? []),
               _buildLevelSection('Level 3: Compound Skills', groupedSkills['Compound'] ?? []),
               _buildLevelSection('Level 4: Game Context', groupedSkills['Game Context'] ?? []),
             ],
          );
        },
      ),
    );
  }

  Map<String, List<Skill>> _groupSkillsByLevel(List<Skill> skills) {
    Map<String, List<Skill>> grouped = {};
    for (var skill in skills) {
      final level = skill.level ?? 'Atomic';
      if (!grouped.containsKey(level)) {
        grouped[level] = [];
      }
      grouped[level]!.add(skill);
    }
    return grouped;
  }

  Widget _buildLevelSection(String title, List<Skill> skills) {
    if (skills.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        ...skills.map((skill) => _buildSkillCard(context, skill)),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildSkillCard(BuildContext context, Skill skill) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/skills/${skill.id}');
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  skill.thumbnailUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 180,
                    color: Colors.grey[800],
                    child: const Center(child: Icon(Icons.sports_soccer, size: 60, color: Colors.white54)),
                  ),
                ),
                // Level Badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      skill.level ?? 'Skill',
                      style: GoogleFonts.outfit(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _getDifficultyColor(skill.difficulty), width: 1.5),
                    ),
                    child: Text(
                      skill.difficulty,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Locked/Unlocked Indicator (Placeholder for now)
                if (false) // Logic to check prerequisites
                Positioned.fill(
                  child: Container(
                    color: Colors.black54,
                    child: const Icon(Icons.lock, color: Colors.white, size: 40),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    skill.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    skill.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white60),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (skill.prerequisites != null && skill.prerequisites!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Prerequisites: ${skill.prerequisites!.length} skills',
                      style: const TextStyle(color: Colors.orangeAccent, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return Colors.greenAccent;
      case 'intermediate':
        return Colors.orangeAccent;
      case 'advanced':
        return Colors.redAccent;
      default:
        return Colors.blueAccent;
    }
  }
}
