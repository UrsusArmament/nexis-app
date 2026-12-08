import 'package:flutter/material.dart';

import '../theme/mesh_theme.dart' show MeshPalette;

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
      'NEXIS Mesh\u2122',
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
    );
    final maker = Text.rich(
      TextSpan(
        text: 'by Ursus ',
        children: [
          TextSpan(
            text: 'Works',
            style: TextStyle(
              color: MeshPalette.blue,
              fontWeight: FontWeight.w700,
            ),
          ),
          const TextSpan(text: '\u2122'),
        ],
      ),
      style: const TextStyle(fontSize: 11),
    );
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
                      ? Row(
                          children: [name, const SizedBox(width: 4), maker],
                        )
                      : Column(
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
