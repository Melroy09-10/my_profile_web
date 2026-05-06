import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/particle_background.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        const Positioned.fill(child: ParticleBackground()),
        // Background Decorative Gradients
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.15),
                  AppColors.primary.withOpacity(0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -150,
          left: -150,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accent.withOpacity(0.1),
                  AppColors.accent.withOpacity(0),
                ],
              ),
            ),
          ),
        ),
        Container(
          height: size.height,
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context) ? 24 : size.width * 0.1,
          ),
          child: Responsive(
            mobile: _buildMobileHero(context),
            desktop: _buildDesktopHero(context),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopHero(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 3, child: _buildIntroText(context)),
        const SizedBox(width: 40),
        Expanded(flex: 2, child: _buildProfileImage(context)),
      ],
    );
  }

  Widget _buildMobileHero(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildProfileImage(context),
        const SizedBox(height: 60),
        _buildIntroText(context),
      ],
    );
  }

  Widget _buildIntroText(BuildContext context) {
    return Column(
      crossAxisAlignment: Responsive.isMobile(context)
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Text(
            "Welcome to my portfolio",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              letterSpacing: 1.2,
            ),
          ),
        ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
        const SizedBox(height: 24),
        RichText(
          textAlign: Responsive.isMobile(context)
              ? TextAlign.center
              : TextAlign.start,
          text: TextSpan(
            children: [
              TextSpan(
                text: "Hi, I'm ",
                style: GoogleFonts.poppins(
                  fontSize: Responsive.isMobile(context) ? 32 : 56,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).textTheme.displayLarge?.color,
                ),
              ),
              TextSpan(
                text: "Melroy",
                style: GoogleFonts.poppins(
                  fontSize: Responsive.isMobile(context) ? 40 : 72,
                  fontWeight: FontWeight.w800,
                  foreground: Paint()
                    ..shader = AppColors.primaryGradient.createShader(
                      const Rect.fromLTWH(0, 0, 200, 70),
                    ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.1),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          child: _AnimatedRoleText(),
        ).animate().fadeIn(delay: 400.ms),
        const SizedBox(height: 32),
        Text(
          "I build exceptional digital experiences that are fast, accessible, and visually stunning.",
          textAlign: Responsive.isMobile(context)
              ? TextAlign.center
              : TextAlign.start,
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: Theme.of(
              context,
            ).textTheme.bodyMedium?.color?.withOpacity(0.8),
            height: 1.6,
          ),
        ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
        const SizedBox(height: 48),
        _buildActionButtons(context),
        const SizedBox(height: 48),
        _buildSocialLinks(context),
      ],
    );
  }

  Widget _buildProfileImage(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Rotating Outer Ring
          Container(
                width: Responsive.isMobile(context) ? 260 : 420,
                height: Responsive.isMobile(context) ? 260 : 420,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                    width: 2,
                  ),
                ),
              )
              .animate(onPlay: (controller) => controller.repeat())
              .rotate(duration: 10.seconds),

          // Static Profile Container
          Container(
            width: Responsive.isMobile(context) ? 220 : 380,
            height: Responsive.isMobile(context) ? 220 : 380,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 40,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: ClipOval(
                child: Container(
                  color: Theme.of(context).cardColor,
                  child: const Icon(
                    Icons.person_rounded,
                    size: 120,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ).animate().scale(duration: 1.seconds, curve: Curves.elasticOut),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: Responsive.isMobile(context)
          ? WrapAlignment.center
          : WrapAlignment.start,
      children: [
        _PrimaryButton(
          text: "Download CV",
          icon: Icons.download_rounded,
          onPressed: () {},
        ),
        _SecondaryButton(text: "Contact Me", onPressed: () {}),
      ],
    ).animate().fadeIn(delay: 800.ms);
  }

  Widget _buildSocialLinks(BuildContext context) {
    return Row(
      mainAxisAlignment: Responsive.isMobile(context)
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        _SocialIcon(icon: FontAwesomeIcons.github, url: AppStrings.githubUrl),
        _SocialIcon(
          icon: FontAwesomeIcons.linkedin,
          url: AppStrings.linkedinUrl,
        ),
        _SocialIcon(
          icon: Icons.alternate_email_rounded,
          url: "mailto:${AppStrings.email}",
        ),
      ],
    ).animate().fadeIn(delay: 1.seconds);
  }
}

class _PrimaryButton extends StatefulWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const _PrimaryButton({
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: 300.ms,
        transform: _isHovered
            ? (Matrix4.identity()..scale(1.05))
            : Matrix4.identity(),
        child: ElevatedButton.icon(
          onPressed: widget.onPressed,
          icon: Icon(widget.icon, size: 20),
          label: Text(
            widget.text,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: _isHovered ? 12 : 4,
            shadowColor: AppColors.primary.withOpacity(0.5),
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _SecondaryButton({required this.text, required this.onPressed});

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: 300.ms,
        transform: _isHovered
            ? (Matrix4.identity()..scale(1.05))
            : Matrix4.identity(),
        child: OutlinedButton(
          onPressed: widget.onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: BorderSide(color: AppColors.primary, width: 2),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            backgroundColor: _isHovered
                ? AppColors.primary.withOpacity(0.05)
                : Colors.transparent,
          ),
          child: Text(
            widget.text,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class _AnimatedRoleText extends StatefulWidget {
  @override
  State<_AnimatedRoleText> createState() => _AnimatedRoleTextState();
}

class _AnimatedRoleTextState extends State<_AnimatedRoleText> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        setState(() {
          _index = (_index + 1) % AppStrings.roles.length;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, 0.5),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Text(
        AppStrings.roles[_index],
        key: ValueKey<int>(_index),
        style: GoogleFonts.poppins(
          fontSize: Responsive.isMobile(context) ? 22 : 32,
          fontWeight: FontWeight.w600,
          color: AppColors.secondary,
        ),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final dynamic icon;
  final String url;

  const _SocialIcon({required this.icon, required this.url});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: 300.ms,
        margin: const EdgeInsets.only(right: 12),
        transform: _isHovered
            ? (Matrix4.identity()..translate(0, -5))
            : Matrix4.identity(),
        child: Container(
          decoration: BoxDecoration(
            color: _isHovered
                ? AppColors.primary.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered
                  ? AppColors.primary.withOpacity(0.3)
                  : Colors.transparent,
            ),
          ),
          child: IconButton(
            onPressed: () {},
            icon: widget.icon is IconData
                ? Icon(widget.icon, size: 24)
                : FaIcon(widget.icon as FaIconData?, size: 24),
            color: _isHovered
                ? AppColors.primary
                : Theme.of(
                    context,
                  ).textTheme.bodyLarge?.color?.withOpacity(0.6),
          ),
        ),
      ),
    );
  }
}
