import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/glass_container.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 120,
        horizontal: Responsive.isMobile(context) ? 24 : size.width * 0.1,
      ),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 80),
          _buildSkillGroups(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          "Technical Expertise",
          style: GoogleFonts.poppins(
            fontSize: Responsive.isMobile(context) ? 36 : 48,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ).animate().fadeIn().slideY(begin: 0.1),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ).animate().fadeIn(delay: 200.ms).scaleX(),
      ],
    );
  }

  Widget _buildSkillGroups(BuildContext context) {
    return Wrap(
      spacing: 32,
      runSpacing: 32,
      alignment: WrapAlignment.center,
      children: [
        _SkillGroup(
          title: "Programming",
          icon: Icons.terminal_rounded,
          skills: [
            _SkillItem("Java", 0.85, FontAwesomeIcons.java),
            _SkillItem("C Language", 0.75, FontAwesomeIcons.code),
          ],
        ),
        _SkillGroup(
          title: "Web Technologies",
          icon: Icons.language_rounded,
          skills: [
            _SkillItem("Flutter & Dart", 0.9, FontAwesomeIcons.mobileScreen),
            _SkillItem("React.js", 0.75, FontAwesomeIcons.react),
            _SkillItem("JavaScript", 0.8, FontAwesomeIcons.js),
            _SkillItem("HTML5 / CSS3", 0.95, FontAwesomeIcons.html5),
          ],
        ),
        _SkillGroup(
          title: "Backend & DB",
          icon: Icons.storage_rounded,
          skills: [
            _SkillItem("Firebase", 0.85, FontAwesomeIcons.fire),
            _SkillItem("MySQL", 0.8, FontAwesomeIcons.database),
            _SkillItem("MongoDB", 0.7, FontAwesomeIcons.database),
            _SkillItem("Git / GitHub", 0.9, FontAwesomeIcons.github),
          ],
        ),
        _SkillGroup(
          title: "Creative Design",
          icon: Icons.palette_rounded,
          skills: [
            _SkillItem("Adobe Photoshop", 0.7, FontAwesomeIcons.image),
            _SkillItem("Poster Design", 0.85, Icons.art_track_rounded),
            _SkillItem("Photo Editing", 0.9, Icons.camera_rounded),
          ],
        ),
      ],
    );
  }
}

class _SkillGroup extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<_SkillItem> skills;

  const _SkillGroup({required this.title, required this.icon, required this.skills});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      width: Responsive.isMobile(context) ? double.infinity : 380,
      padding: const EdgeInsets.all(32),
      borderRadius: 32,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ...skills,
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.95, 0.95));
  }
}

class _SkillItem extends StatefulWidget {
  final String name;
  final double level;
  final dynamic icon;

  const _SkillItem(this.name, this.level, this.icon);

  @override
  State<_SkillItem> createState() => _SkillItemState();
}

class _SkillItemState extends State<_SkillItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            Row(
              children: [
                widget.icon is IconData 
                    ? Icon(widget.icon, size: 18, color: _isHovered ? AppColors.primary : AppColors.secondary)
                    : FaIcon(widget.icon as FaIconData?, size: 18, color: _isHovered ? AppColors.primary : AppColors.secondary),
                const SizedBox(width: 12),
                Text(
                  widget.name, 
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: _isHovered ? AppColors.primary : null,
                  ),
                ),
                const Spacer(),
                Text(
                  "${(widget.level * 100).toInt()}%",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                AnimatedContainer(
                  duration: 1.seconds,
                  curve: Curves.easeOutCubic,
                  height: 8,
                  width: MediaQuery.of(context).size.width * widget.level * 0.2, // Rough estimation for simplicity
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: _isHovered ? [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ] : [],
                  ),
                ).animate().shimmer(duration: 2.seconds),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
