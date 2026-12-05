// NEXIS: Street / Topo / Sat at the top left of the map.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import 'map_area.dart';
import 'nexis_maps.dart';
import 'saved_maps_screen.dart';

class NexisLayerButtons extends StatefulWidget {
  /// Where the map is looking, for starting a download there.
  final (LatLng, double) Function() view;
  const NexisLayerButtons({super.key, required this.view});

  @override
  State<NexisLayerButtons> createState() => _NexisLayerButtonsState();
}

class _NexisLayerButtonsState extends State<NexisLayerButtons> {
  @override
  void initState() {
    super.initState();
    unawaited(NexisMaps.instance.load());
  }

  @override
  Widget build(BuildContext context) {
    final maps = NexisMaps.instance;
    final scheme = Theme.of(context).colorScheme;
    Widget note(String text, {bool error = false}) => Card(
      color: error ? scheme.errorContainer : null,
      margin: const EdgeInsets.only(top: 4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          text,
          style: TextStyle(color: error ? scheme.onErrorContainer : null),
        ),
      ),
    );
    return ListenableBuilder(
      listenable: maps,
      builder: (context, _) {
        final date = maps.savedDate;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Wrap(
                  spacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (final l in NexisMapLayer.values)
                      ChoiceChip(
                        label: Text(l.label),
                        showCheckmark: false,
                        visualDensity: VisualDensity.compact,
                        selected: maps.layer == l,
                        onSelected: (_) => maps.select(l),
                      ),
                    IconButton(
                      tooltip: 'Saved maps',
                      icon: const Icon(Icons.download_for_offline_outlined),
                      onPressed: () {
                        final (center, zoom) = widget.view();
                        unawaited(
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  SavedMapsScreen(center: center, zoom: zoom),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            if (maps.unavailable)
              note(
                '${maps.layer.fullName} view not available for this region',
                error: true,
              ),
            if (date != null) note('Saved map · ${nexisDate(date)}'),
            if (maps.layer != NexisMapLayer.street)
              note('Map: USGS The National Map'),
          ],
        );
      },
    );
  }
}
