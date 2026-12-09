import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;
import 'package:material_ui/material_ui.dart' as material;
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino;

import 'app_localizations_en.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    material.GlobalMaterialLocalizations.delegate,
    cupertino.GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('uk')
  ];

  /// No description provided for @denchik.
  ///
  /// In en, this message translates to:
  /// **'Denchik'**
  String get denchik;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @noAudioTracksFoundOnTheDevice.
  ///
  /// In en, this message translates to:
  /// **'No audio tracks found on the device.'**
  String get noAudioTracksFoundOnTheDevice;

  /// No description provided for @failedToLoadTheMediaLibrary.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the media library'**
  String get failedToLoadTheMediaLibrary;

  /// No description provided for @createAPlayerToStartPlayback.
  ///
  /// In en, this message translates to:
  /// **'Create a player to start playback.'**
  String get createAPlayerToStartPlayback;

  /// No description provided for @playerError.
  ///
  /// In en, this message translates to:
  /// **'Player error'**
  String get playerError;

  /// No description provided for @localLibary.
  ///
  /// In en, this message translates to:
  /// **'LOCAL LIBARY'**
  String get localLibary;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlaying;

  /// No description provided for @tracksU.
  ///
  /// In en, this message translates to:
  /// **'TRACKS'**
  String get tracksU;

  /// No description provided for @noQueue.
  ///
  /// In en, this message translates to:
  /// **'NO QUEUE'**
  String get noQueue;

  /// No description provided for @selectAPlayer.
  ///
  /// In en, this message translates to:
  /// **'Select a player'**
  String get selectAPlayer;

  /// No description provided for @removeCurrentPlayer.
  ///
  /// In en, this message translates to:
  /// **'Remove current player'**
  String get removeCurrentPlayer;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @loadingMusic.
  ///
  /// In en, this message translates to:
  /// **'Loading music...'**
  String get loadingMusic;

  /// No description provided for @uploadMusicFromTheDevice.
  ///
  /// In en, this message translates to:
  /// **'Upload music from the device'**
  String get uploadMusicFromTheDevice;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @queue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queue;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @unknownArtist.
  ///
  /// In en, this message translates to:
  /// **'Unknown artist'**
  String get unknownArtist;

  /// No description provided for @selectMusic.
  ///
  /// In en, this message translates to:
  /// **'Select music'**
  String get selectMusic;

  /// No description provided for @thePlayersHaveNotYetBeenCreated.
  ///
  /// In en, this message translates to:
  /// **'The players have not yet been created.'**
  String get thePlayersHaveNotYetBeenCreated;

  /// No description provided for @newPlayer.
  ///
  /// In en, this message translates to:
  /// **'New player'**
  String get newPlayer;

  /// No description provided for @createPlayer.
  ///
  /// In en, this message translates to:
  /// **'Creaye player'**
  String get createPlayer;

  /// No description provided for @playlists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get playlists;

  /// No description provided for @allYourPlaylists.
  ///
  /// In en, this message translates to:
  /// **'All your playlists'**
  String get allYourPlaylists;

  /// No description provided for @artists.
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get artists;

  /// No description provided for @allYourArtists.
  ///
  /// In en, this message translates to:
  /// **'All your artists'**
  String get allYourArtists;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @yourFavoriteSongs.
  ///
  /// In en, this message translates to:
  /// **'Your favorite songs'**
  String get yourFavoriteSongs;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon...'**
  String get comingSoon;

  /// No description provided for @noPlaylistsYet.
  ///
  /// In en, this message translates to:
  /// **'No playlists yet.'**
  String get noPlaylistsYet;

  /// No description provided for @playlistNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Playlist name empty.'**
  String get playlistNameEmpty;

  /// No description provided for @playlistNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Playlist name too long.'**
  String get playlistNameTooLong;

  /// No description provided for @newPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New playlist'**
  String get newPlaylist;

  /// No description provided for @nameThePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Name the playlist'**
  String get nameThePlaylist;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editName;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletePlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Deleting a playlist'**
  String get deletePlaylistTitle;

  /// Confirm playlist deletion
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the playlist {playlist}?'**
  String deletePlaylistConfirm(String playlist);

  /// No description provided for @newPlaylistName.
  ///
  /// In en, this message translates to:
  /// **'New playlist name'**
  String get newPlaylistName;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @playlistNotFound.
  ///
  /// In en, this message translates to:
  /// **'Platlist not found'**
  String get playlistNotFound;

  /// No description provided for @playlistIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Playlist is empty'**
  String get playlistIsEmpty;

  /// Number of tracks
  ///
  /// In en, this message translates to:
  /// **'Number of tracks: {number}'**
  String numberOfTracks(int number);

  /// No description provided for @noFavoriteTracks.
  ///
  /// In en, this message translates to:
  /// **'No favorite tracks'**
  String get noFavoriteTracks;

  /// No description provided for @noArtistsUploadSongs.
  ///
  /// In en, this message translates to:
  /// **'No artists. Upload songs.'**
  String get noArtistsUploadSongs;

  /// No description provided for @tracksL.
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get tracksL;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @mix.
  ///
  /// In en, this message translates to:
  /// **'Mix'**
  String get mix;

  /// No description provided for @track.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get track;

  /// No description provided for @tracks.
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get tracks;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutSonora.
  ///
  /// In en, this message translates to:
  /// **'About Sonora'**
  String get aboutSonora;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Sonora is a local music player built for people who want to keep their music on their own devices.\n\nNo streaming services. No recommendations. Just your music and your playlists.'**
  String get aboutDescription;

  /// No description provided for @aboutFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get aboutFeatures;

  /// No description provided for @aboutLocalPlayback.
  ///
  /// In en, this message translates to:
  /// **'Local music playback'**
  String get aboutLocalPlayback;

  /// No description provided for @aboutMusicLibrary.
  ///
  /// In en, this message translates to:
  /// **'Music library'**
  String get aboutMusicLibrary;

  /// No description provided for @aboutFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get aboutFavorites;

  /// No description provided for @aboutPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get aboutPlaylists;

  /// No description provided for @aboutShuffleRepeat.
  ///
  /// In en, this message translates to:
  /// **'Shuffle & repeat'**
  String get aboutShuffleRepeat;

  /// No description provided for @aboutMultiplePlayers.
  ///
  /// In en, this message translates to:
  /// **'Multiple player instances'**
  String get aboutMultiplePlayers;

  /// Displays the application version
  ///
  /// In en, this message translates to:
  /// **'Version: '**
  String aboutVersion(String number);

  /// No description provided for @aboutLinks.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get aboutLinks;

  /// No description provided for @aboutGithub.
  ///
  /// In en, this message translates to:
  /// **'Project GitHub'**
  String get aboutGithub;

  /// No description provided for @aboutSupport.
  ///
  /// In en, this message translates to:
  /// **'A penny for tea'**
  String get aboutSupport;

  /// No description provided for @aboutYouFoundSomething.
  ///
  /// In en, this message translates to:
  /// **'You found something...'**
  String get aboutYouFoundSomething;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'uk': return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
