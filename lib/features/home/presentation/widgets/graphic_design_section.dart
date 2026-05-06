import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/glass_container.dart';

class GraphicDesignSection extends StatelessWidget {
  const GraphicDesignSection({super.key});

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
          _buildGallery(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          "Design Portfolio",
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
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ).animate().fadeIn(delay: 200.ms).scaleX(),
      ],
    );
  }

  Widget _buildGallery(BuildContext context) {
    final List<Map<String, String>> designs = [
      {
        "title": "Abstract Art",
        "category": "Poster Design",
        "image":
            "https://images.unsplash.com/photo-1626785774573-4b799315345d?w=800&q=80",
      },
      {
        "title": "Brand Identity",
        "category": "Logo Design",
        "image":
            "https://images.unsplash.com/photo-1572044162444-ad60f128bde2?w=800&q=80",
      },
      {
        "title": "Modern UI",
        "category": "Web Design",
        "image":
            "https://images.unsplash.com/photo-1558655146-d09347e92766?w=800&q=80",
      },
      {
        "title": "Creative Poster",
        "category": "Graphic Design",
        "image":
            "https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=800&q=80",
      },
      {
        "title": "Digital Illustration",
        "category": "Art",
        "image":
            "https://images.unsplash.com/photo-1626785774625-ddc7c82a1e5e?w=800&q=80",
      },
      {
        "title": "Product Design",
        "category": "Mockup",
        "image":
            "https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800&q=80",
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = Responsive.isMobile(context)
            ? 1
            : (Responsive.isTablet(context) ? 2 : 3);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 1,
          ),
          itemCount: designs.length,
          itemBuilder: (context, index) {
            return _GalleryItem(
              imageUrl: designs[index]["image"]!,
              title: designs[index]["title"]!,
              category: designs[index]["category"]!,
            );
          },
        );
      },
    );
  }
}

class _GalleryItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String category;

  const _GalleryItem({
    required this.imageUrl,
    required this.title,
    required this.category,
  });

  @override
  State<_GalleryItem> createState() => _GalleryItemState();
}

class _GalleryItemState extends State<_GalleryItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showFullscreen(context),
        child: AnimatedContainer(
          duration: 400.ms,
          curve: Curves.easeOutQuart,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.secondary.withOpacity(0.2),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ]
                : [],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(widget.imageUrl, fit: BoxFit.cover)
                    .animate(target: _isHovered ? 1 : 0)
                    .scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1.1, 1.1),
                    ),

                // Overlay
                AnimatedContainer(
                  duration: 400.ms,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        _isHovered
                            ? Colors.black.withOpacity(0.8)
                            : Colors.transparent,
                      ],
                    ),
                  ),
                ),

                // Content
                if (_isHovered)
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.category,
                          style: GoogleFonts.poppins(
                            color: AppColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                          ),
                        ).animate().fadeIn().slideY(begin: 0.2),
                        const SizedBox(height: 4),
                        Text(
                          widget.title,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                      ],
                    ),
                  ),

                // Zoom Icon
                if (_isHovered)
                  const Positioned(
                    top: 20,
                    right: 20,
                    child: CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: Icon(
                        Icons.fullscreen_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ).animate().fadeIn().scale(),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).scale(begin: const Offset(0.95, 0.95));
  }

  void _showFullscreen(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            InteractiveViewer(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(widget.imageUrl),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CircleAvatar(
                backgroundColor: Colors.black54,
                child: IconButton(
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
