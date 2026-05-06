import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/responsive.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? AppColors.darkCard.withOpacity(0.5) 
            : AppColors.lightSurface,
        border: Border(
          top: BorderSide(
            color: AppColors.primary.withOpacity(0.1),
          ),
        ),
      ),
      child: Column(
        children: [
          _buildLogo(),
          const SizedBox(height: 32),
          Text(
            "Building digital products, brands, and experiences.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _socialBtn(FontAwesomeIcons.github),
              const SizedBox(width: 24),
              _socialBtn(FontAwesomeIcons.linkedin),
              const SizedBox(width: 24),
              _socialBtn(FontAwesomeIcons.instagram),
              const SizedBox(width: 24),
              _socialBtn(FontAwesomeIcons.twitter),
            ],
          ),
          const SizedBox(height: 60),
          Divider(color: AppColors.primary.withOpacity(0.1)),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "© 2026 Designed & Built by ",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
              Text(
                AppStrings.name,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        "M.",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _socialBtn(dynamic icon) {
    return _HoverSocialBtn(icon: icon);
  }
}

class _HoverSocialBtn extends StatefulWidget {
  final dynamic icon;

  const _HoverSocialBtn({required this.icon});

  @override
  State<_HoverSocialBtn> createState() => _HoverSocialBtnState();
}

class _HoverSocialBtnState extends State<_HoverSocialBtn> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: _isHovered ? (Matrix4.identity()..translate(0, -5)) : Matrix4.identity(),
        child: IconButton(
          onPressed: () {},
          icon: widget.icon is IconData 
              ? Icon(widget.icon, size: 22)
              : FaIcon(widget.icon as FaIconData?, size: 22),
          color: _isHovered ? AppColors.primary : Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.5),
        ),
      ),
    );
  }
}
