import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/custom_button.dart';

class AuthSuccessSheetWidget extends StatefulWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onButtonPressed;

  const AuthSuccessSheetWidget({
    super.key,
    this.title = 'Successful!',
    this.message = 'Your account is created successfully\nand ready now.',
    this.buttonText = 'Browse Home',
    required this.onButtonPressed,
  });

  // opens the blurred curved bottom sheet over the current screen
  static Future<void> show(
    BuildContext context, {
    String title = 'Successful!',
    String message = 'Your account is created successfully\nand ready now.',
    String buttonText = 'Browse Home',
    VoidCallback? onButtonPressed,
  }) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: Colors.black.withValues(alpha: 0.22),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return Stack(
          children: [
            // soft background blur like the reference design
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: const SizedBox.expand(),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: AuthSuccessSheetWidget(
                title: title,
                message: message,
                buttonText: buttonText,
                onButtonPressed: () {
                  Navigator.of(dialogContext).pop();
                  onButtonPressed?.call();
                },
              ),
            ),
          ],
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.25),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  State<AuthSuccessSheetWidget> createState() => _AuthSuccessSheetWidgetState();
}

class _AuthSuccessSheetWidgetState extends State<AuthSuccessSheetWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _circleScale;
  late final Animation<double> _confettiProgress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _circleScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.elasticOut),
    );
    _confettiProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 1.0, curve: Curves.easeOutCubic),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ClipPath(
        clipper: _TopArchClipper(),
        child: Container(
          width: double.infinity,
          color: AppColors.surfaceLowest,
          padding: EdgeInsets.fromLTRB(
            24,
            52,
            24,
            24 + MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 160,
                height: 120,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _ConfettiPainter(
                        progress: _confettiProgress.value,
                      ),
                      child: Center(
                        child: Transform.scale(
                          scale: _circleScale.value,
                          child: Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 38,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 28),
              CustomButton(
                text: widget.buttonText,
                onPressed: widget.onButtonPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopArchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 34)
      ..quadraticBezierTo(size.width / 2, -24, size.width, 34)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _ConfettiParticle {
  final double angle;
  final double distance;
  final Color color;
  final double size;
  final bool isRect;

  const _ConfettiParticle(
    this.angle,
    this.distance,
    this.color,
    this.size,
    this.isRect,
  );
}

class _ConfettiPainter extends CustomPainter {
  final double progress;

  const _ConfettiPainter({required this.progress});

  static const _particles = [
    _ConfettiParticle(-2.7, 60, Color(0xFF4285F4), 5, true),
    _ConfettiParticle(-2.2, 54, Color(0xFFEA4335), 4, false),
    _ConfettiParticle(-1.7, 62, Color(0xFFFBBC05), 5, true),
    _ConfettiParticle(-1.2, 56, Color(0xFF34A853), 4, false),
    _ConfettiParticle(-0.7, 62, Color(0xFFA855F7), 5, true),
    _ConfettiParticle(-0.2, 58, Color(0xFFEA4335), 4, false),
    _ConfettiParticle(0.35, 62, Color(0xFF4285F4), 4, false),
    _ConfettiParticle(0.9, 54, Color(0xFFFBBC05), 5, true),
    _ConfettiParticle(2.3, 56, Color(0xFF34A853), 4, false),
    _ConfettiParticle(2.85, 60, Color(0xFFA855F7), 5, true),
    _ConfettiParticle(-2.45, 44, Color(0xFF1FC96B), 3.5, false),
    _ConfettiParticle(-0.95, 46, Color(0xFF4285F4), 3.5, false),
    _ConfettiParticle(0.6, 46, Color(0xFFEA4335), 3.5, true),
    _ConfettiParticle(2.55, 44, Color(0xFFFBBC05), 3.5, true),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    // fade slightly at the very end while staying gently visible like the mockup
    final opacity = progress < 0.2 ? progress / 0.2 : 1.0;

    for (final p in _particles) {
      final radius = 24 + p.distance * progress;
      final dx = center.dx + math.cos(p.angle) * radius;
      final dy = center.dy + math.sin(p.angle) * radius;
      final paint = Paint()..color = p.color.withValues(alpha: opacity * 0.9);

      if (p.isRect) {
        canvas.save();
        canvas.translate(dx, dy);
        canvas.rotate(p.angle + progress * 0.8);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 1.4,
              height: p.size * 0.7,
            ),
            const Radius.circular(1.5),
          ),
          paint,
        );
        canvas.restore();
      } else {
        canvas.drawCircle(Offset(dx, dy), p.size * 0.55, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
