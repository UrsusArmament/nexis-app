import 'package:flutter/material.dart';

/// The NEXIS Mesh mark at the top left of every main tab: the bear head with
/// "NEXIS Mesh by Ursus Works", on two lines where the screen is narrow.
class NexisBrand extends StatelessWidget {
  const NexisBrand({super.key});

  static const _wideFrom = 700.0;

  /// Room to give it in [AppBar.leadingWidth].
  static double widthFor(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= _wideFrom ? 260 : 116;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= _wideFrom;
    final color = Theme.of(context).colorScheme.onSurface;
    const name = Text(
      'NEXIS Mesh',
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
    );
    const maker = Text('by Ursus Works', style: TextStyle(fontSize: 11));
    return Semantics(
      label: 'NEXIS Mesh by Ursus Works',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Row(
          children: [
            Image.asset('assets/icons/nexis_bear.png', width: 34, height: 34),
            const SizedBox(width: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: DefaultTextStyle.merge(
                  style: TextStyle(color: color, height: 1.15),
                  child: wide
                      ? const Row(
                          children: [name, SizedBox(width: 4), maker],
                        )
                      : const Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [name, maker],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
