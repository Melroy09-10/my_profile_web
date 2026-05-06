import 'dart:math';
import 'package:flutter/material.dart';

class ParticleBackground extends StatefulWidget {
  const ParticleBackground({super.key});

  @override
  State<ParticleBackground> createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<ParticleBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    for (int i = 0; i < 50; i++) {
      _particles.add(Particle(
        position: Offset(_random.nextDouble(), _random.nextDouble()),
        radius: _random.nextDouble() * 3 + 1,
        velocity: Offset((_random.nextDouble() - 0.5) * 0.002, (_random.nextDouble() - 0.5) * 0.002),
        opacity: _random.nextDouble() * 0.5 + 0.1,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        for (var particle in _particles) {
          particle.position += particle.velocity;
          if (particle.position.dx < 0) particle.position = Offset(1, particle.position.dy);
          if (particle.position.dx > 1) particle.position = Offset(0, particle.position.dy);
          if (particle.position.dy < 0) particle.position = Offset(particle.position.dx, 1);
          if (particle.position.dy > 1) particle.position = Offset(particle.position.dx, 0);
        }
        return CustomPaint(
          painter: ParticlePainter(_particles, Theme.of(context).primaryColor),
          size: Size.infinite,
        );
      },
    );
  }
}

class Particle {
  Offset position;
  final double radius;
  final Offset velocity;
  final double opacity;

  Particle({
    required this.position,
    required this.radius,
    required this.velocity,
    required this.opacity,
  });
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final Color color;

  ParticlePainter(this.particles, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final paint = Paint()
        ..color = color.withOpacity(particle.opacity)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(particle.position.dx * size.width, particle.position.dy * size.height),
        particle.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
