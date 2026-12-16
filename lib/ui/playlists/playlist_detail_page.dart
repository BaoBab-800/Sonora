import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sonora/core/theme/theme.dart';
import 'package:sonora/core/l10n/l10n.dart';
import 'package:sonora/core/providers/playlist_providers.dart';
import 'package:sonora/core/providers/track_providers.dart';
import 'package:sonora/core/providers/player_providers.dart';

import 'package:sonora/data/player_controller/track.dart';
import 'package:sonora/data/player_engine/player_status.dart';

import 'player_supporter.dart';
import '../widgets/track_artwork.dart';

class PlaylistDetailPage extends ConsumerWidget {
  final String playlistId;

  const PlaylistDetailPage({super.key, required this.playlistId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistAsync = ref.watch(playlistByIdProvider(playlistId));

    return playlistAsync.when(
      data: (playlist) {
        if (playlist == null) {
          return const _PlaylistNotFound();
        }

        return _PlaylistDetailView(playlist: playlist);
      },
      loading: () => const _LoadingView(),
      error: (error, stack) => _ErrorView(error: error),
    );
  }
}

class _PlaylistDetailView extends ConsumerStatefulWidget {
  final PlaylistSnapshot playlist;

  const _PlaylistDetailView({required this.playlist});

  @override
  ConsumerState<_PlaylistDetailView> createState() =>
      _PlaylistDetailViewState();
}

class _PlaylistDetailViewState extends ConsumerState<_PlaylistDetailView> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final trackRepo = ref.watch(trackRepositoryProvider);

    final tracks = widget.playlist.trackIds
        .map(trackRepo.getById)
        .whereType<Track>()
        .toList();
    final query = _query.trim().toLowerCase();
    final visibleTracks = query.isEmpty
        ? tracks
        : tracks
              .where(
                (track) => '${track.title} ${track.artist ?? ''}'
                    .toLowerCase()
                    .contains(query),
              )
              .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          PlaylistHeader(
            name: widget.playlist.name,
            trackCount: tracks.length,
            icon: Icon(
              Icons.queue_music,
              size: 48,
              color: context.colors.onPrimaryContainer,
            ),
          ),

          SliverToBoxAdapter(child: PlaylistPlaybackButtons(tracks: tracks)),

          SliverToBoxAdapter(
            child: _TrackSearchField(
              onChanged: (value) => setState(() => _query = value),
            ),
          ),

          _PlaylistTrackList(
            playlistId: widget.playlist.id,
            tracks: visibleTracks,
            playbackTracks: tracks,
            canReorder: query.isEmpty,
          ),
        ],
      ),
    );
  }
}

class PlaylistHeader extends StatelessWidget {
  final String name;
  final int trackCount;
  final Widget icon;

  const PlaylistHeader({
    super.key,
    required this.name,
    required this.trackCount,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SliverAppBar(
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),

      pinned: true,
      expandedHeight: 160,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [colors.primaryContainer, colors.surface],
            ),
          ),

          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 26),
                icon,

                const SizedBox(height: 8),
                Text(
                  context.l10n.numberOfTracks(trackCount),
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PlaylistPlaybackButtons extends ConsumerWidget {
  final List<Track> tracks;

  const PlaylistPlaybackButtons({super.key, required this.tracks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPlaying = ref.watch(
      currentPlayerStateProvider.select((s) {
        final state = s.value;
        if (state == null) return false;
        return state.status == PlayerStatus.playing && hasQueue(state, tracks);
      }),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: tracks.isEmpty
                  ? null
                  : () => toggleQueuePlayback(ref, tracks),
              icon: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              ),
              label: Text(context.l10n.play),
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.tonalIcon(
              onPressed: tracks.isEmpty
                  ? null
                  : () => playTrack(ref, List.of(tracks)..shuffle(), 0),
              icon: const Icon(Icons.shuffle_rounded),
              label: Text(context.l10n.mix),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaylistTrackList extends ConsumerWidget {
  final String playlistId;
  final List<Track> tracks;
  final List<Track> playbackTracks;
  final bool canReorder;

  const _PlaylistTrackList({
    required this.playlistId,
    required this.tracks,
    required this.playbackTracks,
    required this.canReorder,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tracks.isEmpty) {
      return const _EmptyPlaylist();
    }

    return SliverReorderableList(
      itemCount: tracks.length,
      proxyDecorator: (child, index, animation) {
        return Material(
          elevation: 6,
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          child: child,
        );
      },

      onReorderItem: (oldIndex, newIndex) {
        if (!canReorder) return;
        ref
            .read(playlistControllerProvider)
            .reorderTrack(playlistId, oldIndex, newIndex);
      },

      itemBuilder: (context, index) {
        final track = tracks[index];

        return PlaylistTrackTile(
          key: ValueKey(track.id),
          track: track,
          index: index,
          showIndex: true,
          trailing: canReorder
              ? ReorderableDragStartListener(
                  index: index,
                  child: const Icon(Icons.drag_handle),
                )
              : null,
          playbackIndex: playbackTracks.indexOf(track),
          tracks: playbackTracks,
          onDismissed: () {
            ref
                .read(playlistControllerProvider)
                .removeTrack(playlistId, track.id);
          },
        );
      },
    );
  }
}

class PlaylistTrackTile extends ConsumerWidget {
  final Track track;
  final int index;
  final int? playbackIndex;
  final bool showIndex;
  final List<Track> tracks;
  final VoidCallback? onDismissed;
  final Widget? trailing;

  const PlaylistTrackTile({
    super.key,
    required this.track,
    required this.index,
    this.playbackIndex,
    required this.showIndex,
    required this.tracks,
    this.onDismissed,
    this.trailing,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: ValueKey(track.id),
      direction: onDismissed == null
          ? DismissDirection.none
          : DismissDirection.endToStart,
      background: const _DeleteBackground(),
      onDismissed: (_) => onDismissed?.call(),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        minLeadingWidth: 0,
        horizontalTitleGap: 10,
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showIndex) ...[
              SizedBox(
                width: 24,
                child: Text('${index + 1}', textAlign: TextAlign.center),
              ),
              const SizedBox(width: 6),
            ],
            TrackArtwork(
              track: track,
              size: 44,
              fallback: TrackArtworkPlaceholder(size: 44),
            ),
          ],
        ),

        title: Text(
          track.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Text(
            track.artist ?? context.l10n.unknownArtist,
            style: const TextStyle(fontWeight: FontWeight.w300),
          ),
        ),

        trailing: trailing,
        onTap: () => playTrack(ref, tracks, playbackIndex ?? index),
      ),
    );
  }
}

class _TrackSearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const _TrackSearchField({required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
    child: TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        hintText: context.l10n.searchTracks,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
    ),
  );
}

class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Icon(Icons.delete, color: Colors.white),
    );
  }
}

class _EmptyPlaylist extends StatelessWidget {
  const _EmptyPlaylist();

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: Center(child: Text(context.l10n.playlistIsEmpty)),
    );
  }
}

class _PlaylistNotFound extends StatelessWidget {
  const _PlaylistNotFound();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(context.l10n.playlistNotFound)),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

class _ErrorView extends StatelessWidget {
  final Object error;

  const _ErrorView({required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('$error')));
  }
}
