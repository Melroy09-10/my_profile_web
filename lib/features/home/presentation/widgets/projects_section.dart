import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../portfolio/domain/entities/project.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
          _buildProjectGrid(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          "Featured Projects",
          textAlign: TextAlign.center,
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

  Widget _buildProjectGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = Responsive.isMobile(context) ? 1 : (Responsive.isTablet(context) ? 2 : 3);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 32,
            mainAxisSpacing: 32,
            childAspectRatio: 0.85,
          ),
          itemCount: projects.length,
          itemBuilder: (context, index) {
            return _ProjectCard(project: projects[index]);
          },
        );
      },
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Project project;

  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: 400.ms,
        curve: Curves.easeOutQuart,
        transform: _isHovered ? (Matrix4.identity()..translate(0, -12)) : Matrix4.identity(),
        child: GlassContainer(
          borderRadius: 32,
          padding: EdgeInsets.zero,
          opacity: _isHovered ? 0.12 : 0.08,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Image
              Expanded(
                flex: 5,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        widget.project.imageUrl,
                        fit: BoxFit.cover,
                      ).animate(target: _isHovered ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
                      AnimatedContainer(
                        duration: 400.ms,
                        color: _isHovered ? AppColors.primary.withOpacity(0.6) : Colors.transparent,
                        child: _isHovered ? Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _ProjectActionBtn(icon: FontAwesomeIcons.github, onPressed: () {}),
                              const SizedBox(width: 16),
                              _ProjectActionBtn(icon: FontAwesomeIcons.arrowUpRightFromSquare, onPressed: () {}),
                            ],
                          ).animate().scale().fadeIn(),
                        ) : null,
                      ),
                    ],
                  ),
                ),
              ),
              // Project Info
              Expanded(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.project.title,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.project.description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          height: 1.6,
                          color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
                        ),
                      ),
                      const Spacer(),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.project.tags.map((tag) => _Tag(text: tag)).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).scale(begin: const Offset(0.95, 0.95));
  }
}

class _ProjectActionBtn extends StatelessWidget {
  final dynamic icon;
  final VoidCallback onPressed;

  const _ProjectActionBtn({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: IconButton(
        icon: icon is IconData 
            ? Icon(icon, color: AppColors.primary, size: 20)
            : FaIcon(icon as FaIconData?, color: AppColors.primary, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;

  const _Tag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.primary.withOpacity(0.15)),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12, 
          color: AppColors.primary, 
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
