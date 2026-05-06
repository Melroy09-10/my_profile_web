import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/glass_container.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
          _buildContactContent(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          "Get In Touch",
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

  Widget _buildContactContent(BuildContext context) {
    return Responsive(
      mobile: Column(
        children: [
          _buildContactInfo(context),
          const SizedBox(height: 60),
          _buildContactForm(context),
        ],
      ),
      desktop: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: _buildContactInfo(context)),
          const SizedBox(width: 80),
          Expanded(flex: 3, child: _buildContactForm(context)),
        ],
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let's work together!",
          style: GoogleFonts.poppins(
            fontSize: 32, 
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ).animate().fadeIn(),
        const SizedBox(height: 24),
        Text(
          "I'm currently looking for new opportunities and my inbox is always open. Whether you have a question or just want to say hi, I'll try my best to get back to you!",
          style: GoogleFonts.poppins(
            fontSize: 16,
            height: 1.8,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 48),
        _contactCard(
          icon: Icons.alternate_email_rounded,
          title: "Email",
          value: "melroymathias04@gmail.com",
          onTap: () {},
        ),
        const SizedBox(height: 20),
        _contactCard(
          icon: FontAwesomeIcons.whatsapp,
          title: "WhatsApp",
          value: "+91 8296316075",
          onTap: () {},
        ),
        const SizedBox(height: 20),
        _contactCard(
          icon: Icons.location_on_rounded,
          title: "Location",
          value: "Udupi, Karnataka, India",
          onTap: () {},
        ),
      ],
    );
  }

  Widget _contactCard({
    required dynamic icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: GlassContainer(
        padding: const EdgeInsets.all(20),
        borderRadius: 20,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: icon is IconData 
                  ? Icon(icon, color: AppColors.primary, size: 24)
                  : FaIcon(icon as FaIconData?, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    value,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1);
  }

  Widget _buildContactForm(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(48),
      borderRadius: 32,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Send a Message",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          _buildTextField("Full Name", Icons.person_outline_rounded),
          const SizedBox(height: 24),
          _buildTextField("Email Address", Icons.email_outlined),
          const SizedBox(height: 24),
          _buildTextField("Subject", Icons.subject_rounded),
          const SizedBox(height: 24),
          _buildTextField("Your Message", Icons.message_outlined, maxLines: 5),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 8,
                shadowColor: AppColors.primary.withOpacity(0.5),
              ),
              child: Text(
                "Send Message",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms).slideX(begin: 0.1);
  }

  Widget _buildTextField(String label, IconData icon, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          maxLines: maxLines,
          style: GoogleFonts.poppins(fontSize: 15),
          decoration: InputDecoration(
            hintText: label,
            prefixIcon: Icon(icon, color: AppColors.primary.withOpacity(0.5), size: 20),
            hintStyle: TextStyle(color: AppColors.primary.withOpacity(0.3)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.primary.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            filled: true,
            fillColor: AppColors.primary.withOpacity(0.03),
            contentPadding: const EdgeInsets.all(20),
          ),
        ),
      ],
    );
  }
}
