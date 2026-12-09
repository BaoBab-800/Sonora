import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sonora/core/l10n/l10n.dart';
import 'package:sonora/core/theme/theme.dart';
import 'package:sonora/core/providers/playlist_providers.dart';
import 'package:sonora/core/providers/favorite_providers.dart';

import 'package:sonora/data/player_controller/track.dart';
import 'package:sonora/data/playlists/playlist_model.dart';

import 'create_playlist_dialog.dart';

class AddToPlaylistSheet extends ConsumerWidget {
  final Track track;
  const AddToPlaylistSheet({super.key, required this.track});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistsAsync = ref.watch(playlistsStreamProvider);

    return SafeArea(
      child: playlistsAsync.when(
        data: (playlists) => ListView(
          shrinkWrap: true,
          children: [
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await showDialog(
                  context: context,
                  builder: (_) => CreatePlaylistDialog(initialTrack: track),
                );
              },

              child: Row(
                children: [
                  const Icon(Icons.add),
                  const SizedBox(width: 6),
                  Text(context.l10n.newPlaylist),
                ],
              ),
            ),

            const SizedBox(height: 4),
            _FavoriteCheckTile(track: track),
            for (final playlist in playlists)
              _PlaylistCheckTile(playlist: playlist, track: track),
          ],
        ),
        loading: () => const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => Padding(
          padding: const EdgeInsets.all(16),
          child: Text('$error'),
        ),
      ),
    );
  }
}

class _FavoriteCheckTile extends ConsumerWidget {
  final Track track;
  const _FavoriteCheckTile({required this.track});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isInFavorite = ref.watch(isFavoriteProvider(track.id)).value ?? false;

    return ListTile(
      title: Text(context.l10n.favorite),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Icon(
          isInFavorite
              ? Icons.favorite
              : Icons.favorite_border,
          color: isInFavorite ? context.colors.primary : null,
        ),
      ),
      onTap: () async {
        final repository = ref.read(favoritesRepositoryProvider);
        await repository.toggle(track.id);
      },
    );
  }
}

class _PlaylistCheckTile extends ConsumerWidget {
  final Playlist playlist;
  final Track track;
  const _PlaylistCheckTile({required this.playlist, required this.track});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isInPlaylist = playlist.trackIds.contains(track.id);

    return CheckboxListTile(
      title: Text(playlist.name),
      value: isInPlaylist,
      onChanged: (_) {
        final controller = ref.read(playlistControllerProvider);
        if (isInPlaylist) {
          controller.removeTrack(playlist.id, track.id);
        } else {
          controller.addTrack(playlist.id, track.id);
        }
      },
    );
  }
}