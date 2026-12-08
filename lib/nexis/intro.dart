import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Plays the logo animation on launch, then shows [child]. A tap skips it.
///
/// The orange bear and "Ursus Works" come up first. The bear changes to the
/// dark one and "NEXIS MESH" is typed out below the maker's name.
class NexisIntro extends StatefulWidget {
  const NexisIntro({super.key, required this.child});

  final Widget child;

  @override
  State<NexisIntro> createState() => _NexisIntroState();
}

class _NexisIntroState extends State<NexisIntro>
    with SingleTickerProviderStateMixin {
  static const _length = Duration(milliseconds: 4800);
  static const _gold = Color(0xFFC8922A);
  static const _title = 'NEXIS MESH\u2122';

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

  // 0 to 1 between [from] and [to], as a share of the whole animation.
  double _span(double from, double to) =>
      ((_controller.value - from) / (to - from)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    if (_done) return widget.child;
    final screen = MediaQuery.sizeOf(context);
    // About twice the old 140 px on a laptop, less on a phone, and capped
    // so it does not take over a large monitor.
    final logoSize = math
        .min(screen.shortestSide * 0.32, screen.width * 0.55)
        .clamp(120.0, 360.0);
    final textSize = (logoSize * 0.11).clamp(14.0, 40.0);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _finish,
      child: ColoredBox(
        color: Colors.black,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final appear = Curves.easeOut.transform(_span(0.0, 0.14));
            final makerIn = Curves.easeOut.transform(_span(0.10, 0.22));
            final swap = Curves.easeInOut.transform(_span(0.34, 0.48));
            final typed = _span(0.52, 0.84);
            final leave = Curves.easeIn.transform(_span(0.93, 1.0));
            final count = (typed * _title.length).round();
            // The block cursor blinks from when the bear changes.
            final cursorOn = swap > 0.3 &&
                _controller.value < 0.93 &&
                (_controller.value * _length.inMilliseconds ~/ 400).isEven;
            return Opacity(
              opacity: 1 - leave,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Opacity(
                      opacity: appear,
                      child: Transform.scale(
                        scale: 0.88 + 0.12 * appear,
                        child: SizedBox(
                          width: logoSize,
                          height: logoSize,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Opacity(
                                opacity: 1 - swap,
                                child: Image.asset(
                                  'assets/images/intro_logo_orange.png',
                                  filterQuality: FilterQuality.high,
                                ),
                              ),
                              Opacity(
                                opacity: swap,
                                child: Image.asset(
                                  'assets/images/intro_logo_dark.png',
                                  filterQuality: FilterQuality.high,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: logoSize * 0.14),
                    Opacity(
                      opacity: makerIn,
                      child: Text.rich(
                        const TextSpan(
                          text: 'URSUS ',
                          children: [
                            TextSpan(
                              text: 'WORKS',
                              style: TextStyle(color: _gold),
                            ),
                            TextSpan(text: '\u2122'),
                          ],
                        ),
                        style: _style(textSize, Colors.white),
                      ),
                    ),
                    SizedBox(height: textSize * 0.7),
                    // The unseen rest holds the width, so the text grows to
                    // the right without shifting.
                    Text.rich(
                      TextSpan(
                        text: _title.substring(0, count),
                        children: [
                          TextSpan(
                            text: '\u2588',
                            style: TextStyle(
                              color: cursorOn
                                  ? Colors.white
                                  : Colors.transparent,
                            ),
                          ),
                          TextSpan(
                            text: _title.substring(count),
                            style: const TextStyle(color: Colors.transparent),
                          ),
                        ],
                      ),
                      style: _style(textSize * 0.9, Colors.white),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  TextStyle _style(double size, Color color) => TextStyle(
    fontFamily: 'JetBrains Mono',
    color: color,
    fontSize: size,
    fontWeight: FontWeight.w700,
    letterSpacing: size * 0.22,
    decoration: TextDecoration.none,
  );
}
