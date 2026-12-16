// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get denchik => 'Denchik';

  @override
  String get menu => 'Menu';

  @override
  String get settings => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get noAudioTracksFoundOnTheDevice => 'No audio tracks found on the device.';

  @override
  String get failedToLoadTheMediaLibrary => 'Failed to load the media library';

  @override
  String get createAPlayerToStartPlayback => 'Create a player to start playback.';

  @override
  String get playerError => 'Player error';

  @override
  String get localLibary => 'LOCAL LIBARY';

  @override
  String get nowPlaying => 'NOW PLAYING';

  @override
  String get tracksU => 'TRACKS';

  @override
  String get noQueue => 'NO QUEUE';

  @override
  String get selectAPlayer => 'Select a player';

  @override
  String get removeCurrentPlayer => 'Remove current player';

  @override
  String get players => 'Players';

  @override
  String get ok => 'Ok';

  @override
  String get loadingMusic => 'Loading music...';

  @override
  String get uploadMusicFromTheDevice => 'Upload music from the device';

  @override
  String get close => 'Close';

  @override
  String get queue => 'Queue';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get unknownArtist => 'Unknown artist';

  @override
  String get selectMusic => 'Select music';

  @override
  String get thePlayersHaveNotYetBeenCreated => 'The players have not yet been created.';

  @override
  String get newPlayer => 'New player';

  @override
  String get createPlayer => 'Creaye player';

  @override
  String get playlists => 'Playlists';

  @override
  String get allYourPlaylists => 'All your playlists';

  @override
  String get artists => 'Artists';

  @override
  String get allYourArtists => 'All your artists';

  @override
  String get favorite => 'Favorite';

  @override
  String get yourFavoriteSongs => 'Your favorite songs';

  @override
  String get collection => 'Collection';

  @override
  String get comingSoon => 'Coming soon...';

  @override
  String get noPlaylistsYet => 'No playlists yet.';

  @override
  String get playlistNameEmpty => 'Playlist name empty.';

  @override
  String get playlistNameTooLong => 'Playlist name too long.';

  @override
  String get newPlaylist => 'New playlist';

  @override
  String get nameThePlaylist => 'Name the playlist';

  @override
  String get create => 'Create';

  @override
  String get editName => 'Edit name';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get delete => 'Delete';

  @override
  String get deletePlaylistTitle => 'Deleting a playlist';

  @override
  String deletePlaylistConfirm(String playlist) {
    return 'Are you sure you want to delete the playlist $playlist?';
  }

  @override
  String get newPlaylistName => 'New playlist name';

  @override
  String get save => 'Save';

  @override
  String get playlistNotFound => 'Platlist not found';

  @override
  String get playlistIsEmpty => 'Playlist is empty';

  @override
  String numberOfTracks(int number) {
    return 'Number of tracks: $number';
  }

  @override
  String get noFavoriteTracks => 'No favorite tracks';

  @override
  String get noArtistsUploadSongs => 'No artists. Upload songs.';

  @override
  String get tracksL => 'Tracks';

  @override
  String get play => 'Play';

  @override
  String get mix => 'Mix';

  @override
  String get track => 'Track';

  @override
  String get tracks => 'Tracks';

  @override
  String get about => 'About';

  @override
  String get aboutSonora => 'About Sonora';

  @override
  String get aboutDescription => 'Sonora is a local music player built for people who want to keep their music on their own devices.\n\nNo streaming services. No recommendations. Just your music and your playlists.';

  @override
  String get aboutFeatures => 'Features';

  @override
  String get aboutLocalPlayback => 'Local music playback';

  @override
  String get aboutMusicLibrary => 'Music library';

  @override
  String get aboutFavorites => 'Favorites';

  @override
  String get aboutPlaylists => 'Playlists';

  @override
  String get aboutShuffleRepeat => 'Shuffle & repeat';

  @override
  String get aboutMultiplePlayers => 'Multiple player instances';

  @override
  String aboutVersion(String number) {
    return 'Version: ';
  }

  @override
  String get aboutLinks => 'Links';

  @override
  String get aboutGithub => 'Project GitHub';

  @override
  String get aboutSupport => 'A penny for tea';

  @override
  String get aboutYouFoundSomething => 'You found something...';

  @override
  String get searchTracks => 'Search tracks';
}
