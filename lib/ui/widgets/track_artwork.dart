import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sonora/core/providers/track_providers.dart';
import 'package:sonora/data/player_controller/track.dart';

class TrackArtwork extends ConsumerWidget {
  final Track track;
  final double size;
  final Widget fallback;

  const TrackArtwork({
    super.key,
    required this.track,
    required this.size,
    required this.fallback,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final source = track.source.split('?').first;
    if (!RegExp(r'\.(mp3|m4a|flac)$', caseSensitive: false).hasMatch(source)) {
      return SizedBox.square(dimension: size, child: fallback);
    }

    final id = int.tryParse(track.id);
    if (id == null) return SizedBox.square(dimension: size, child: fallback);

    final artwork = ref.watch(trackArtworkProvider(id));
    return artwork.when(
      data: (bytes) => bytes == null || bytes.isEmpty
          ? SizedBox.square(dimension: size, child: fallback)
          : ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(
                bytes,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    SizedBox.square(dimension: size, child: fallback),
              ),
            ),
      loading: () => SizedBox.square(dimension: size, child: fallback),
      error: (_, _) => SizedBox.square(dimension: size, child: fallback),
    );
  }
}

class TrackArtworkPlaceholder extends StatelessWidget {
  final double size;

  const TrackArtworkPlaceholder({super.key, required this.size});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0x22FFFFFF)
          : const Color(0xFFEDEEF0),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Icon(
      Icons.music_note_rounded,
      size: size * 0.56,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.28),
    ),
  );
}
