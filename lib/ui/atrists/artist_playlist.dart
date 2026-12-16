import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sonora/core/l10n/l10n.dart';
import 'package:sonora/core/theme/theme.dart';
import 'package:sonora/core/providers/artists_provider.dart';
import 'package:sonora/core/providers/player_providers.dart';

import 'package:sonora/data/player_engine/player_status.dart';

import '../playlists/playlist_detail_page.dart';
import '../playlists/player_supporter.dart';
import '../playlists/add_to_playlist_sheet.dart';

class ArtistPlaylist extends ConsumerStatefulWidget {
  final String artistKey;
  const ArtistPlaylist({super.key, required this.artistKey});

  @override
  ConsumerState<ArtistPlaylist> createState() => _ArtistPlaylistState();
}

class _ArtistPlaylistState extends ConsumerState<ArtistPlaylist> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final artist = ref.watch(artistProvider(widget.artistKey));
    final tracks = ref.watch(artistTracksProvider(widget.artistKey));
    final query = _query.trim().toLowerCase();
    final visibleTracks = query.isEmpty
        ? tracks
        : tracks.where(
            (track) => '${track.title} ${track.artist ?? ''}'
              .toLowerCase()
              .contains(query)).toList();
    final playerState = ref.watch(currentPlayerStateProvider).value;
    final isArtistQueue = hasQueue(playerState, tracks);
    final isPlaying = isArtistQueue && playerState?.status == PlayerStatus.playing;
    final theme = Theme.of(context);

    final name = artist?.name ?? '';
    final initial = artist == null || artist.isUnknown || name.isEmpty
        ? '?'
        : String.fromCharCode(name.runes.first).toUpperCase();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(pinned: true),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 64,
                    backgroundColor: context.colors.primaryContainer,
                    child: Text(
                      initial,
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: context.colors.onPrimaryContainer,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    _tracksLabel(context, tracks.length),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: tracks.isEmpty
                              ? null
                              : () => toggleQueuePlayback(ref, tracks),
                          icon: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                          ),
                          label: Text(context.l10n.play),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: tracks.isEmpty
                              ? null
                              : () => playTrack(
                                  ref,
                                  List.of(tracks)..shuffle(),
                                  0,
                                ),
                          icon: const Icon(Icons.shuffle_rounded),
                          label: Text(context.l10n.mix),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: context.l10n.searchTracks,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final track = visibleTracks[index];
              return Dismissible(
                key: ValueKey(track.id),
                direction: DismissDirection.endToStart,
                background: const _AddToPlaylistBackground(),
                confirmDismiss: (_) async {
                  await showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => AddToPlaylistSheet(track: track),
                  );
                  return false;
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: PlaylistTrackTile(
                    track: track,
                    index: index,
                    playbackIndex: tracks.indexOf(track),
                    showIndex: false,
                    tracks: tracks,
                  ),
                ),
              );
            }, childCount: visibleTracks.length),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 96)),
        ],
      ),
    );
  }

  String _tracksLabel(BuildContext context, int n) {
    final mod10 = n % 10, mod100 = n % 100;
    if (mod10 == 1 && mod100 != 11)
      return '$n ${context.l10n.track.toLowerCase()}';
    if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14))
      return '$n ${context.l10n.tracks.toLowerCase()}';
    return '$n ${context.l10n.tracksL.toLowerCase()}';
  }
}

class _AddToPlaylistBackground extends StatelessWidget {
  const _AddToPlaylistBackground();

  @override
  Widget build(BuildContext context) => Container(
    alignment: Alignment.centerRight,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    color: Theme.of(context).colorScheme.primaryContainer,
    child: Icon(
      Icons.playlist_add_rounded,
      color: Theme.of(context).colorScheme.onPrimaryContainer,
    ),
  );
}
