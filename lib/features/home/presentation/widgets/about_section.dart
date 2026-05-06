import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/glass_container.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
          _buildContent(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          "About Me",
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

  Widget _buildContent(BuildContext context) {
    return Responsive(
      mobile: Column(
        children: [
          _buildImage(context),
          const SizedBox(height: 40),
          _buildDescription(context),
        ],
      ),
      desktop: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 2, child: _buildImage(context)),
          const SizedBox(width: 80),
          Expanded(flex: 3, child: _buildDescription(context)),
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: GlassContainer(
        borderRadius: 24,
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            "https://cdn-icons-png.flaticon.com/512/3135/3135715.png", // Placeholder
            height: Responsive.isMobile(context) ? 250 : 400,
            fit: BoxFit.contain,
          ),
        ),
      ),
    ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.9, 0.9));
  }

  Widget _buildDescription(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Crafting digital stories through code and design.",
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            height: 1.3,
          ),
        ).animate().fadeIn(delay: 300.ms),
        const SizedBox(height: 24),
        Text(
          AppStrings.aboutMe,
          style: GoogleFonts.poppins(
            fontSize: 18,
            height: 1.8,
            color: Theme.of(
              context,
            ).textTheme.bodyMedium?.color?.withOpacity(0.8),
          ),
        ).animate().fadeIn(delay: 500.ms),
        const SizedBox(height: 40),
        _buildInfoGrid(context),
        const SizedBox(height: 40),
        _buildStats(context),
      ],
    );
  }

  Widget _buildInfoGrid(BuildContext context) {
    return Wrap(
      spacing: 40,
      runSpacing: 20,
      children: [
        _infoItem("Degree", "MCA (Pursuing)"),
        _infoItem("Location", "Udupi, Karnataka"),
        _infoItem("Focus", "Full Stack Development"),
        _infoItem("Experience", "Fresher / Freelance"),
      ],
    ).animate().fadeIn(delay: 700.ms);
  }

  Widget _infoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontSize: 14,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context) {
    return Row(
      children: [
        _statItem("10+", "Projects Done"),
        const SizedBox(width: 40),
        _statItem("5+", "Tech Stack"),
      ],
    ).animate().fadeIn(delay: 900.ms);
  }

  Widget _statItem(String count, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          count,
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }
}
