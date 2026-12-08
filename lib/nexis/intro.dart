import 'dart:async';

import 'package:flutter/material.dart';

/// Plays a short logo animation on launch, then shows [child]. A tap skips it.
class NexisIntro extends StatefulWidget {
  const NexisIntro({super.key, required this.child});

  final Widget child;

  @override
  State<NexisIntro> createState() => _NexisIntroState();
}

class _NexisIntroState extends State<NexisIntro>
    with SingleTickerProviderStateMixin {
  static const _length = Duration(milliseconds: 2400);
  static const _gold = Color(0xFFC8922A);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _length,
  );
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(_finish);
  }

  void _finish() {
    if (mounted && !_done) setState(() => _done = true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Fades in over [from]..[to] of the animation, as a share of its length.
  Animation<double> _fade(double from, double to) => CurvedAnimation(
    parent: _controller,
    curve: Interval(from, to, curve: Curves.easeOut),
  );

  @override
  Widget build(BuildContext context) {
    if (_done) return widget.child;
    final logo = _fade(0.0, 0.45);
    final name = _fade(0.35, 0.65);
    final maker = _fade(0.5, 0.8);
    final leave = _fade(0.88, 1.0);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _finish,
      child: ColoredBox(
        color: Colors.black,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Opacity(
            opacity: 1 - leave.value,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Opacity(
                    opacity: logo.value,
                    child: Transform.scale(
                      scale: 0.85 + 0.15 * logo.value,
                      child: Image.asset(
                        'assets/icons/nexis_bear.png',
                        width: 140,
                        height: 140,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Opacity(
                    opacity: name.value,
                    child: const Text(
                      'NEXIS Mesh',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 4,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Opacity(
                    opacity: maker.value,
                    child: const Text.rich(
                      TextSpan(
                        text: 'by Ursus ',
                        children: [
                          TextSpan(
                            text: 'Works',
                            style: TextStyle(color: _gold),
                          ),
                        ],
                      ),
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        letterSpacing: 2,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
