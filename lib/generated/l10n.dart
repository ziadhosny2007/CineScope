// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Cinema Scope`
  String get appName {
    return Intl.message('Cinema Scope', name: 'appName', desc: '', args: []);
  }

  /// `Find your next obsession.`
  String get findNextObsession {
    return Intl.message(
      'Find your next obsession.',
      name: 'findNextObsession',
      desc: '',
      args: [],
    );
  }

  /// `A WORLD OF STORIES`
  String get worldOfStories {
    return Intl.message(
      'A WORLD OF STORIES',
      name: 'worldOfStories',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `CURATED FOR YOU`
  String get curatedForYou {
    return Intl.message(
      'CURATED FOR YOU',
      name: 'curatedForYou',
      desc: '',
      args: [],
    );
  }

  /// `Less scrolling.\nMore great stories.`
  String get lessScrollingMoreStories {
    return Intl.message(
      'Less scrolling.\nMore great stories.',
      name: 'lessScrollingMoreStories',
      desc: '',
      args: [],
    );
  }

  /// `Discover remarkable films, hidden gems and your next all-time favorite.`
  String get discoverRemarkableFilms {
    return Intl.message(
      'Discover remarkable films, hidden gems and your next all-time favorite.',
      name: 'discoverRemarkableFilms',
      desc: '',
      args: [],
    );
  }

  /// `MADE FOR MOVIE NIGHTS`
  String get madeForMovieNights {
    return Intl.message(
      'MADE FOR MOVIE NIGHTS',
      name: 'madeForMovieNights',
      desc: '',
      args: [],
    );
  }

  /// `Your taste.\nYour watchlist.`
  String get yourTasteYourWatchlist {
    return Intl.message(
      'Your taste.\nYour watchlist.',
      name: 'yourTasteYourWatchlist',
      desc: '',
      args: [],
    );
  }

  /// `Save the films that catch your eye. Make every movie night a good one.`
  String get saveFilmsForLater {
    return Intl.message(
      'Save the films that catch your eye. Make every movie night a good one.',
      name: 'saveFilmsForLater',
      desc: '',
      args: [],
    );
  }

  /// `YOUR NEXT CHAPTER STARTS HERE`
  String get yourNextChapter {
    return Intl.message(
      'YOUR NEXT CHAPTER STARTS HERE',
      name: 'yourNextChapter',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back.`
  String get welcomeBack {
    return Intl.message(
      'Welcome back.',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Good stories are waiting for you.`
  String get goodStoriesWaiting {
    return Intl.message(
      'Good stories are waiting for you.',
      name: 'goodStoriesWaiting',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get emailAddress {
    return Intl.message(
      'Email address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `or continue with`
  String get orContinueWith {
    return Intl.message(
      'or continue with',
      name: 'orContinueWith',
      desc: '',
      args: [],
    );
  }

  /// `New to Cinema Scope? Create an account`
  String get newToAppCreateAccount {
    return Intl.message(
      'New to Cinema Scope? Create an account',
      name: 'newToAppCreateAccount',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get logIn {
    return Intl.message('Log in', name: 'logIn', desc: '', args: []);
  }

  /// `Start your story.`
  String get startYourStory {
    return Intl.message(
      'Start your story.',
      name: 'startYourStory',
      desc: '',
      args: [],
    );
  }

  /// `A world of cinema, tailored to you.`
  String get cinemaTailoredToYou {
    return Intl.message(
      'A world of cinema, tailored to you.',
      name: 'cinemaTailoredToYou',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get fullName {
    return Intl.message('Full name', name: 'fullName', desc: '', args: []);
  }

  /// `Use at least 8 characters, a number and a symbol.`
  String get passwordRequirements {
    return Intl.message(
      'Use at least 8 characters, a number and a symbol.',
      name: 'passwordRequirements',
      desc: '',
      args: [],
    );
  }

  /// `Privacy notice`
  String get privacyNotice {
    return Intl.message(
      'Privacy notice',
      name: 'privacyNotice',
      desc: '',
      args: [],
    );
  }

  /// `Google`
  String get google {
    return Intl.message('Google', name: 'google', desc: '', args: []);
  }

  /// `Already have an account? Log in`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account? Log in',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your\npassword?`
  String get forgotYourPassword {
    return Intl.message(
      'Forgot your\npassword?',
      name: 'forgotYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `No worries. Enter your email and we’ll send you a secure password reset link.`
  String get resetPasswordDescription {
    return Intl.message(
      'No worries. Enter your email and we’ll send you a secure password reset link.',
      name: 'resetPasswordDescription',
      desc: '',
      args: [],
    );
  }

  /// `Send reset link`
  String get sendResetLink {
    return Intl.message(
      'Send reset link',
      name: 'sendResetLink',
      desc: '',
      args: [],
    );
  }

  /// `Remember your password? Log in`
  String get rememberPassword {
    return Intl.message(
      'Remember your password? Log in',
      name: 'rememberPassword',
      desc: '',
      args: [],
    );
  }

  /// `Check your inbox`
  String get checkYourInbox {
    return Intl.message(
      'Check your inbox',
      name: 'checkYourInbox',
      desc: '',
      args: [],
    );
  }

  /// `We sent a password reset link to`
  String get resetLinkSentTo {
    return Intl.message(
      'We sent a password reset link to',
      name: 'resetLinkSentTo',
      desc: '',
      args: [],
    );
  }

  /// `Follow the link in your email to choose a new password. The link expires in 15 minutes.`
  String get followEmailLink {
    return Intl.message(
      'Follow the link in your email to choose a new password. The link expires in 15 minutes.',
      name: 'followEmailLink',
      desc: '',
      args: [],
    );
  }

  /// `Didn’t receive it?`
  String get didNotReceiveEmail {
    return Intl.message(
      'Didn’t receive it?',
      name: 'didNotReceiveEmail',
      desc: '',
      args: [],
    );
  }

  /// `Resend email`
  String get resendEmail {
    return Intl.message(
      'Resend email',
      name: 'resendEmail',
      desc: '',
      args: [],
    );
  }

  /// `Back to log in`
  String get backToLogIn {
    return Intl.message(
      'Back to log in',
      name: 'backToLogIn',
      desc: '',
      args: [],
    );
  }

  /// `A fresh start.`
  String get freshStart {
    return Intl.message(
      'A fresh start.',
      name: 'freshStart',
      desc: '',
      args: [],
    );
  }

  /// `Choose a strong password to keep your account safe.`
  String get chooseStrongPassword {
    return Intl.message(
      'Choose a strong password to keep your account safe.',
      name: 'chooseStrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPassword {
    return Intl.message(
      'New password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Strong password`
  String get strongPassword {
    return Intl.message(
      'Strong password',
      name: 'strongPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password`
  String get confirmPassword {
    return Intl.message(
      'Confirm password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters`
  String get atLeastEightCharacters {
    return Intl.message(
      'At least 8 characters',
      name: 'atLeastEightCharacters',
      desc: '',
      args: [],
    );
  }

  /// `A number and a special character`
  String get numberAndSpecialCharacter {
    return Intl.message(
      'A number and a special character',
      name: 'numberAndSpecialCharacter',
      desc: '',
      args: [],
    );
  }

  /// `You’re all set.`
  String get allSet {
    return Intl.message('You’re all set.', name: 'allSet', desc: '', args: []);
  }

  /// `Your password has been updated.`
  String get passwordUpdated {
    return Intl.message(
      'Your password has been updated.',
      name: 'passwordUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Log in and get back to great cinema.`
  String get logInAndReturnToCinema {
    return Intl.message(
      'Log in and get back to great cinema.',
      name: 'logInAndReturnToCinema',
      desc: '',
      args: [],
    );
  }

  /// `SECURE ACCOUNT. ENDLESS STORIES.`
  String get secureAccountEndlessStories {
    return Intl.message(
      'SECURE ACCOUNT. ENDLESS STORIES.',
      name: 'secureAccountEndlessStories',
      desc: '',
      args: [],
    );
  }

  /// `GOOD EVENING, {name}`
  String goodEvening(String name) {
    return Intl.message(
      'GOOD EVENING, $name',
      name: 'goodEvening',
      desc: '',
      args: [name],
    );
  }

  /// `What’s your scene?`
  String get whatsYourScene {
    return Intl.message(
      'What’s your scene?',
      name: 'whatsYourScene',
      desc: '',
      args: [],
    );
  }

  /// `Tonight’s picks`
  String get tonightsPicks {
    return Intl.message(
      'Tonight’s picks',
      name: 'tonightsPicks',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get seeAll {
    return Intl.message('See all', name: 'seeAll', desc: '', args: []);
  }

  /// `Thriller`
  String get thriller {
    return Intl.message('Thriller', name: 'thriller', desc: '', args: []);
  }

  /// `Sci-fi`
  String get sciFi {
    return Intl.message('Sci-fi', name: 'sciFi', desc: '', args: []);
  }

  /// `Mystery`
  String get mystery {
    return Intl.message('Mystery', name: 'mystery', desc: '', args: []);
  }

  /// `Find your next favorite.`
  String get findNextFavorite {
    return Intl.message(
      'Find your next favorite.',
      name: 'findNextFavorite',
      desc: '',
      args: [],
    );
  }

  /// `Popular right now`
  String get popularRightNow {
    return Intl.message(
      'Popular right now',
      name: 'popularRightNow',
      desc: '',
      args: [],
    );
  }

  /// `{count} films`
  String filmCount(int count) {
    return Intl.message(
      '$count films',
      name: 'filmCount',
      desc: '',
      args: [count],
    );
  }

  /// `Refine your scene`
  String get refineYourScene {
    return Intl.message(
      'Refine your scene',
      name: 'refineYourScene',
      desc: '',
      args: [],
    );
  }

  /// `Find the kind of story you’re in the mood for.`
  String get discoveryFilterDescription {
    return Intl.message(
      'Find the kind of story you’re in the mood for.',
      name: 'discoveryFilterDescription',
      desc: '',
      args: [],
    );
  }

  /// `Genre`
  String get genre {
    return Intl.message('Genre', name: 'genre', desc: '', args: []);
  }

  /// `Release year`
  String get releaseYear {
    return Intl.message(
      'Release year',
      name: 'releaseYear',
      desc: '',
      args: [],
    );
  }

  /// `Minimum rating`
  String get minimumRating {
    return Intl.message(
      'Minimum rating',
      name: 'minimumRating',
      desc: '',
      args: [],
    );
  }

  /// `Sort by`
  String get sortBy {
    return Intl.message('Sort by', name: 'sortBy', desc: '', args: []);
  }

  /// `Most popular`
  String get mostPopular {
    return Intl.message(
      'Most popular',
      name: 'mostPopular',
      desc: '',
      args: [],
    );
  }

  /// `Reset all`
  String get resetAll {
    return Intl.message('Reset all', name: 'resetAll', desc: '', args: []);
  }

  /// `Your watchlist`
  String get yourWatchlist {
    return Intl.message(
      'Your watchlist',
      name: 'yourWatchlist',
      desc: '',
      args: [],
    );
  }

  /// `Good films. Saved for a great night.`
  String get goodFilmsSaved {
    return Intl.message(
      'Good films. Saved for a great night.',
      name: 'goodFilmsSaved',
      desc: '',
      args: [],
    );
  }

  /// `Recently added`
  String get recentlyAdded {
    return Intl.message(
      'Recently added',
      name: 'recentlyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Mark watched`
  String get markWatched {
    return Intl.message(
      'Mark watched',
      name: 'markWatched',
      desc: '',
      args: [],
    );
  }

  /// `Swipe to remove`
  String get swipeHint {
    return Intl.message(
      'Swipe to remove',
      name: 'swipeHint',
      desc: '',
      args: [],
    );
  }

  /// `Your space`
  String get yourSpace {
    return Intl.message('Your space', name: 'yourSpace', desc: '', args: []);
  }

  /// `Account section`
  String get accountSection {
    return Intl.message(
      'Account section',
      name: 'accountSection',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get logOut {
    return Intl.message('Log out', name: 'logOut', desc: '', args: []);
  }

  /// `Cinema Scope {version} · Made for movie lovers`
  String appVersionMadeFor(String version) {
    return Intl.message(
      'Cinema Scope $version · Made for movie lovers',
      name: 'appVersionMadeFor',
      desc: '',
      args: [version],
    );
  }

  /// `Edit profile`
  String get editProfile {
    return Intl.message(
      'Edit profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message('Appearance', name: 'appearance', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Privacy & security`
  String get privacySecurity {
    return Intl.message(
      'Privacy & security',
      name: 'privacySecurity',
      desc: '',
      args: [],
    );
  }

  /// `About & credits`
  String get aboutCredits {
    return Intl.message(
      'About & credits',
      name: 'aboutCredits',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get deleteAccount {
    return Intl.message(
      'Delete account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `FEATURED FILM`
  String get featuredFilm {
    return Intl.message(
      'FEATURED FILM',
      name: 'featuredFilm',
      desc: '',
      args: [],
    );
  }

  /// `The story`
  String get theStory {
    return Intl.message('The story', name: 'theStory', desc: '', args: []);
  }

  /// `DIRECTOR`
  String get director {
    return Intl.message('DIRECTOR', name: 'director', desc: '', args: []);
  }

  /// `LANGUAGE`
  String get language {
    return Intl.message('LANGUAGE', name: 'language', desc: '', args: []);
  }

  /// `Library`
  String get library {
    return Intl.message('Library', name: 'library', desc: '', args: []);
  }

  /// `Read full synopsis`
  String get readFullSynopsis {
    return Intl.message(
      'Read full synopsis',
      name: 'readFullSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `Cast`
  String get cast {
    return Intl.message('Cast', name: 'cast', desc: '', args: []);
  }

  /// `Cast member`
  String get castMember {
    return Intl.message('Cast member', name: 'castMember', desc: '', args: []);
  }

  /// `Supporting cast`
  String get supportingCast {
    return Intl.message(
      'Supporting cast',
      name: 'supportingCast',
      desc: '',
      args: [],
    );
  }

  /// `Similar movies`
  String get similarMovies {
    return Intl.message(
      'Similar movies',
      name: 'similarMovies',
      desc: '',
      args: [],
    );
  }

  /// `A movie from another universe`
  String get noMatchTitle {
    return Intl.message(
      'A movie from another universe',
      name: 'noMatchTitle',
      desc: '',
      args: [],
    );
  }

  /// `No plot twists here.`
  String get noMatchHeadline {
    return Intl.message(
      'No plot twists here.',
      name: 'noMatchHeadline',
      desc: '',
      args: [],
    );
  }

  /// `We couldn’t find a match. Try another title, a different genre, or clear your filters.`
  String get noMatchDescription {
    return Intl.message(
      'We couldn’t find a match. Try another title, a different genre, or clear your filters.',
      name: 'noMatchDescription',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Back to sign up`
  String get backToSignUp {
    return Intl.message(
      'Back to sign up',
      name: 'backToSignUp',
      desc: '',
      args: [],
    );
  }

  /// `CHECK YOUR INBOX`
  String get checkYourInboxUpper {
    return Intl.message(
      'CHECK YOUR INBOX',
      name: 'checkYourInboxUpper',
      desc: '',
      args: [],
    );
  }

  /// `Verify your email.`
  String get verifyYourEmail {
    return Intl.message(
      'Verify your email.',
      name: 'verifyYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `We sent a verification link to`
  String get verificationLinkSentTo {
    return Intl.message(
      'We sent a verification link to',
      name: 'verificationLinkSentTo',
      desc: '',
      args: [],
    );
  }

  /// `Open the link in your inbox, then return here.`
  String get openEmailLink {
    return Intl.message(
      'Open the link in your inbox, then return here.',
      name: 'openEmailLink',
      desc: '',
      args: [],
    );
  }

  /// `Not verified yet. Open the email link and try again.`
  String get notVerifiedYet {
    return Intl.message(
      'Not verified yet. Open the email link and try again.',
      name: 'notVerifiedYet',
      desc: '',
      args: [],
    );
  }

  /// `Resend available in {seconds} seconds`
  String resendAvailableIn(int seconds) {
    return Intl.message(
      'Resend available in $seconds seconds',
      name: 'resendAvailableIn',
      desc: '',
      args: [seconds],
    );
  }

  /// `Didn’t get it? You can send a new link now.`
  String get didntGetItResend {
    return Intl.message(
      'Didn’t get it? You can send a new link now.',
      name: 'didntGetItResend',
      desc: '',
      args: [],
    );
  }

  /// `Demo: mark email as verified`
  String get demoMarkVerified {
    return Intl.message(
      'Demo: mark email as verified',
      name: 'demoMarkVerified',
      desc: '',
      args: [],
    );
  }

  /// `No email is sent from this prototype.`
  String get noEmailSentDemo {
    return Intl.message(
      'No email is sent from this prototype.',
      name: 'noEmailSentDemo',
      desc: '',
      args: [],
    );
  }

  /// `YOU’RE ALL SET`
  String get youreAllSet {
    return Intl.message(
      'YOU’RE ALL SET',
      name: 'youreAllSet',
      desc: '',
      args: [],
    );
  }

  /// `Email verified.`
  String get emailVerified {
    return Intl.message(
      'Email verified.',
      name: 'emailVerified',
      desc: '',
      args: [],
    );
  }

  /// `Your account is ready. Discover your next great film.`
  String get accountReadyDiscover {
    return Intl.message(
      'Your account is ready. Discover your next great film.',
      name: 'accountReadyDiscover',
      desc: '',
      args: [],
    );
  }

  /// `Account confirmed`
  String get accountConfirmed {
    return Intl.message(
      'Account confirmed',
      name: 'accountConfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Demo: verification is simulated in this prototype.`
  String get verificationSimulated {
    return Intl.message(
      'Demo: verification is simulated in this prototype.',
      name: 'verificationSimulated',
      desc: '',
      args: [],
    );
  }

  /// `Make it yours`
  String get makeItYours {
    return Intl.message(
      'Make it yours',
      name: 'makeItYours',
      desc: '',
      args: [],
    );
  }

  /// `Your movie-loving identity.`
  String get movieLovingIdentity {
    return Intl.message(
      'Your movie-loving identity.',
      name: 'movieLovingIdentity',
      desc: '',
      args: [],
    );
  }

  /// `Email address · read only`
  String get emailReadOnly {
    return Intl.message(
      'Email address · read only',
      name: 'emailReadOnly',
      desc: '',
      args: [],
    );
  }

  /// `Demo: tap your name to preview an edit. No changes are saved.`
  String get editProfileDemoHint {
    return Intl.message(
      'Demo: tap your name to preview an edit. No changes are saved.',
      name: 'editProfileDemoHint',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `SAVED`
  String get saved {
    return Intl.message('SAVED', name: 'saved', desc: '', args: []);
  }

  /// `Looking good.`
  String get lookingGood {
    return Intl.message(
      'Looking good.',
      name: 'lookingGood',
      desc: '',
      args: [],
    );
  }

  /// `Your profile changes have been saved in this prototype.`
  String get profileChangesSaved {
    return Intl.message(
      'Your profile changes have been saved in this prototype.',
      name: 'profileChangesSaved',
      desc: '',
      args: [],
    );
  }

  /// `About Cinema Scope`
  String get aboutApp {
    return Intl.message(
      'About Cinema Scope',
      name: 'aboutApp',
      desc: '',
      args: [],
    );
  }

  /// `Made for movie lovers.`
  String get madeForMovieLovers {
    return Intl.message(
      'Made for movie lovers.',
      name: 'madeForMovieLovers',
      desc: '',
      args: [],
    );
  }

  /// `Find your next film. Keep the ones you love close.`
  String get findNextFilmKeepFavorites {
    return Intl.message(
      'Find your next film. Keep the ones you love close.',
      name: 'findNextFilmKeepFavorites',
      desc: '',
      args: [],
    );
  }

  /// `MOVIE DATA PROVIDER`
  String get movieDataProvider {
    return Intl.message(
      'MOVIE DATA PROVIDER',
      name: 'movieDataProvider',
      desc: '',
      args: [],
    );
  }

  /// `This product uses the TMDB API but is not endorsed or certified by TMDB.`
  String get tmdbDisclaimer {
    return Intl.message(
      'This product uses the TMDB API but is not endorsed or certified by TMDB.',
      name: 'tmdbDisclaimer',
      desc: '',
      args: [],
    );
  }

  /// `Visit The Movie Database`
  String get visitTmdb {
    return Intl.message(
      'Visit The Movie Database',
      name: 'visitTmdb',
      desc: '',
      args: [],
    );
  }

  /// `Logo & attribution guidelines`
  String get logoAttribution {
    return Intl.message(
      'Logo & attribution guidelines',
      name: 'logoAttribution',
      desc: '',
      args: [],
    );
  }

  /// `Prototype data disclosure`
  String get prototypeDataDisclosure {
    return Intl.message(
      'Prototype data disclosure',
      name: 'prototypeDataDisclosure',
      desc: '',
      args: [],
    );
  }

  /// `PROTOTYPE / DEMO`
  String get prototypeDemo {
    return Intl.message(
      'PROTOTYPE / DEMO',
      name: 'prototypeDemo',
      desc: '',
      args: [],
    );
  }

  /// `Your account, your choices`
  String get yourAccountYourChoices {
    return Intl.message(
      'Your account, your choices',
      name: 'yourAccountYourChoices',
      desc: '',
      args: [],
    );
  }

  /// `This is a product prototype, not a live service.`
  String get prototypeNotLive {
    return Intl.message(
      'This is a product prototype, not a live service.',
      name: 'prototypeNotLive',
      desc: '',
      args: [],
    );
  }

  /// `Profile information`
  String get profileInformation {
    return Intl.message(
      'Profile information',
      name: 'profileInformation',
      desc: '',
      args: [],
    );
  }

  /// `View your demo name and email address, or preview an edit.`
  String get viewDemoProfile {
    return Intl.message(
      'View your demo name and email address, or preview an edit.',
      name: 'viewDemoProfile',
      desc: '',
      args: [],
    );
  }

  /// `Account deletion`
  String get accountDeletion {
    return Intl.message(
      'Account deletion',
      name: 'accountDeletion',
      desc: '',
      args: [],
    );
  }

  /// `Review what will be removed before confirming`
  String get reviewDeletion {
    return Intl.message(
      'Review what will be removed before confirming',
      name: 'reviewDeletion',
      desc: '',
      args: [],
    );
  }

  /// `Review account deletion`
  String get reviewAccountDeletion {
    return Intl.message(
      'Review account deletion',
      name: 'reviewAccountDeletion',
      desc: '',
      args: [],
    );
  }

  /// `Delete account?`
  String get deleteAccountQuestion {
    return Intl.message(
      'Delete account?',
      name: 'deleteAccountQuestion',
      desc: '',
      args: [],
    );
  }

  /// `This action is permanent.`
  String get actionPermanent {
    return Intl.message(
      'This action is permanent.',
      name: 'actionPermanent',
      desc: '',
      args: [],
    );
  }

  /// `Deleting your account removes your profile, saved movies and account data.`
  String get deleteAccountExplanation {
    return Intl.message(
      'Deleting your account removes your profile, saved movies and account data.',
      name: 'deleteAccountExplanation',
      desc: '',
      args: [],
    );
  }

  /// `Before you continue`
  String get beforeYouContinue {
    return Intl.message(
      'Before you continue',
      name: 'beforeYouContinue',
      desc: '',
      args: [],
    );
  }

  /// `You’ll confirm your password on the next step.`
  String get confirmPasswordNext {
    return Intl.message(
      'You’ll confirm your password on the next step.',
      name: 'confirmPasswordNext',
      desc: '',
      args: [],
    );
  }

  /// `Keep my account`
  String get keepMyAccount {
    return Intl.message(
      'Keep my account',
      name: 'keepMyAccount',
      desc: '',
      args: [],
    );
  }

  /// `Demo only · no real account or data is deleted.`
  String get demoNoRealDeletion {
    return Intl.message(
      'Demo only · no real account or data is deleted.',
      name: 'demoNoRealDeletion',
      desc: '',
      args: [],
    );
  }

  /// `Confirm it’s you`
  String get confirmItsYou {
    return Intl.message(
      'Confirm it’s you',
      name: 'confirmItsYou',
      desc: '',
      args: [],
    );
  }

  /// `To delete {email}, confirm your password.`
  String confirmPasswordForEmail(String email) {
    return Intl.message(
      'To delete $email, confirm your password.',
      name: 'confirmPasswordForEmail',
      desc: '',
      args: [email],
    );
  }

  /// `Enter your password to continue.`
  String get enterPasswordToContinue {
    return Intl.message(
      'Enter your password to continue.',
      name: 'enterPasswordToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Demo: tap the field to enter a simulated valid password.`
  String get simulatedValidation {
    return Intl.message(
      'Demo: tap the field to enter a simulated valid password.',
      name: 'simulatedValidation',
      desc: '',
      args: [],
    );
  }

  /// `Cancel and keep account`
  String get cancelKeepAccount {
    return Intl.message(
      'Cancel and keep account',
      name: 'cancelKeepAccount',
      desc: '',
      args: [],
    );
  }

  /// `ACCOUNT DELETED`
  String get accountDeletedUpper {
    return Intl.message(
      'ACCOUNT DELETED',
      name: 'accountDeletedUpper',
      desc: '',
      args: [],
    );
  }

  /// `Your account\nis deleted.`
  String get accountDeleted {
    return Intl.message(
      'Your account\nis deleted.',
      name: 'accountDeleted',
      desc: '',
      args: [],
    );
  }

  /// `This completes the account-deletion demo. No real account or data was deleted.`
  String get deletionDemoComplete {
    return Intl.message(
      'This completes the account-deletion demo. No real account or data was deleted.',
      name: 'deletionDemoComplete',
      desc: '',
      args: [],
    );
  }

  /// `Prototype / demo confirmation`
  String get prototypeDemoConfirmation {
    return Intl.message(
      'Prototype / demo confirmation',
      name: 'prototypeDemoConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Loading movies…`
  String get loadingMovies {
    return Intl.message(
      'Loading movies…',
      name: 'loadingMovies',
      desc: '',
      args: [],
    );
  }

  /// `Loading results…`
  String get loadingResults {
    return Intl.message(
      'Loading results…',
      name: 'loadingResults',
      desc: '',
      args: [],
    );
  }

  /// `Loading movie details…`
  String get loadingMovieDetails {
    return Intl.message(
      'Loading movie details…',
      name: 'loadingMovieDetails',
      desc: '',
      args: [],
    );
  }

  /// `A little plot twist`
  String get plotTwist {
    return Intl.message(
      'A little plot twist',
      name: 'plotTwist',
      desc: '',
      args: [],
    );
  }

  /// `We couldn’t load the movies right now.`
  String get couldNotLoadMovies {
    return Intl.message(
      'We couldn’t load the movies right now.',
      name: 'couldNotLoadMovies',
      desc: '',
      args: [],
    );
  }

  /// `Please try again.`
  String get pleaseTryAgain {
    return Intl.message(
      'Please try again.',
      name: 'pleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `Your saved movies haven’t changed.`
  String get savedMoviesUnchanged {
    return Intl.message(
      'Your saved movies haven’t changed.',
      name: 'savedMoviesUnchanged',
      desc: '',
      args: [],
    );
  }

  /// `You’re offline`
  String get offline {
    return Intl.message('You’re offline', name: 'offline', desc: '', args: []);
  }

  /// `Check your internet connection to discover more movies.`
  String get checkInternet {
    return Intl.message(
      'Check your internet connection to discover more movies.',
      name: 'checkInternet',
      desc: '',
      args: [],
    );
  }

  /// `Discovery needs an internet connection.`
  String get discoveryNeedsInternet {
    return Intl.message(
      'Discovery needs an internet connection.',
      name: 'discoveryNeedsInternet',
      desc: '',
      args: [],
    );
  }

  /// `Trailer`
  String get trailer {
    return Intl.message('Trailer', name: 'trailer', desc: '', args: []);
  }

  /// `A glimpse of the story`
  String get glimpseOfStory {
    return Intl.message(
      'A glimpse of the story',
      name: 'glimpseOfStory',
      desc: '',
      args: [],
    );
  }

  /// `Concept film • demo player`
  String get conceptFilmDemoPlayer {
    return Intl.message(
      'Concept film • demo player',
      name: 'conceptFilmDemoPlayer',
      desc: '',
      args: [],
    );
  }

  /// `No video is attached. Player controls are shown for layout only.`
  String get noVideoAttached {
    return Intl.message(
      'No video is attached. Player controls are shown for layout only.',
      name: 'noVideoAttached',
      desc: '',
      args: [],
    );
  }

  /// `Find trailers on YouTube`
  String get findTrailersOnYoutube {
    return Intl.message(
      'Find trailers on YouTube',
      name: 'findTrailersOnYoutube',
      desc: '',
      args: [],
    );
  }

  /// `Back to movie`
  String get backToMovie {
    return Intl.message(
      'Back to movie',
      name: 'backToMovie',
      desc: '',
      args: [],
    );
  }

  /// `No trailer available`
  String get noTrailerAvailable {
    return Intl.message(
      'No trailer available',
      name: 'noTrailerAvailable',
      desc: '',
      args: [],
    );
  }

  /// `There isn’t a trailer for this movie yet.`
  String get noTrailerForMovie {
    return Intl.message(
      'There isn’t a trailer for this movie yet.',
      name: 'noTrailerForMovie',
      desc: '',
      args: [],
    );
  }

  /// `You can still explore the movie details.`
  String get youCanStillExplore {
    return Intl.message(
      'You can still explore the movie details.',
      name: 'youCanStillExplore',
      desc: '',
      args: [],
    );
  }

  /// `Trailer availability depends on the movie source.`
  String get trailerAvailabilityNote {
    return Intl.message(
      'Trailer availability depends on the movie source.',
      name: 'trailerAvailabilityNote',
      desc: '',
      args: [],
    );
  }

  /// `Four films. Four worlds to get lost in.`
  String get fourFilmsFourWorlds {
    return Intl.message(
      'Four films. Four worlds to get lost in.',
      name: 'fourFilmsFourWorlds',
      desc: '',
      args: [],
    );
  }

  /// `Curated for your next movie night`
  String get curatedForMovieNight {
    return Intl.message(
      'Curated for your next movie night',
      name: 'curatedForMovieNight',
      desc: '',
      args: [],
    );
  }

  /// `Person details`
  String get personDetails {
    return Intl.message(
      'Person details',
      name: 'personDetails',
      desc: '',
      args: [],
    );
  }

  /// `Acting`
  String get acting {
    return Intl.message('Acting', name: 'acting', desc: '', args: []);
  }

  /// `CONCEPT CAST`
  String get conceptCast {
    return Intl.message(
      'CONCEPT CAST',
      name: 'conceptCast',
      desc: '',
      args: [],
    );
  }

  /// `Biography`
  String get biography {
    return Intl.message('Biography', name: 'biography', desc: '', args: []);
  }

  /// `Known for`
  String get knownFor {
    return Intl.message('Known for', name: 'knownFor', desc: '', args: []);
  }

  /// `{count} movie credits`
  String movieCredits(int count) {
    return Intl.message(
      '$count movie credits',
      name: 'movieCredits',
      desc: '',
      args: [count],
    );
  }

  /// `API states`
  String get apiStates {
    return Intl.message('API states', name: 'apiStates', desc: '', args: []);
  }

  /// `Preview the movie-loading and connection states. Loading, error and offline examples.`
  String get previewLoadingStates {
    return Intl.message(
      'Preview the movie-loading and connection states. Loading, error and offline examples.',
      name: 'previewLoadingStates',
      desc: '',
      args: [],
    );
  }

  /// `Design preview • not an in-app setting`
  String get designPreviewOnly {
    return Intl.message(
      'Design preview • not an in-app setting',
      name: 'designPreviewOnly',
      desc: '',
      args: [],
    );
  }

  /// `Watched recently`
  String get watchedRecently {
    return Intl.message(
      'Watched recently',
      name: 'watchedRecently',
      desc: '',
      args: [],
    );
  }

  /// `You’ve finished this story.`
  String get finishedThisStory {
    return Intl.message(
      'You’ve finished this story.',
      name: 'finishedThisStory',
      desc: '',
      args: [],
    );
  }

  /// `Find your next one on Home.`
  String get findNextOneHome {
    return Intl.message(
      'Find your next one on Home.',
      name: 'findNextOneHome',
      desc: '',
      args: [],
    );
  }

  /// `Your next story starts here.`
  String get emptyWatchlistTitle {
    return Intl.message(
      'Your next story starts here.',
      name: 'emptyWatchlistTitle',
      desc: '',
      args: [],
    );
  }

  /// `Save a film to To watch and build a movie night worth looking forward to.`
  String get emptyWatchlistDescription {
    return Intl.message(
      'Save a film to To watch and build a movie night worth looking forward to.',
      name: 'emptyWatchlistDescription',
      desc: '',
      args: [],
    );
  }

  /// `Remove`
  String get remove {
    return Intl.message('Remove', name: 'remove', desc: '', args: []);
  }

  /// `Removed from To watch`
  String get removedFromToWatch {
    return Intl.message(
      'Removed from To watch',
      name: 'removedFromToWatch',
      desc: '',
      args: [],
    );
  }

  /// `Undo`
  String get undo {
    return Intl.message('Undo', name: 'undo', desc: '', args: []);
  }

  /// `Sort your library`
  String get sortYourLibrary {
    return Intl.message(
      'Sort your library',
      name: 'sortYourLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Keep your next movie easy to find.`
  String get keepMovieEasyToFind {
    return Intl.message(
      'Keep your next movie easy to find.',
      name: 'keepMovieEasyToFind',
      desc: '',
      args: [],
    );
  }

  /// `Title A–Z`
  String get titleAZ {
    return Intl.message('Title A–Z', name: 'titleAZ', desc: '', args: []);
  }

  /// `Highest rated`
  String get highestRated {
    return Intl.message(
      'Highest rated',
      name: 'highestRated',
      desc: '',
      args: [],
    );
  }

  /// `Newest release`
  String get newestRelease {
    return Intl.message(
      'Newest release',
      name: 'newestRelease',
      desc: '',
      args: [],
    );
  }

  /// `Apply sort`
  String get applySort {
    return Intl.message('Apply sort', name: 'applySort', desc: '', args: []);
  }

  /// `The full story`
  String get theFullStory {
    return Intl.message(
      'The full story',
      name: 'theFullStory',
      desc: '',
      args: [],
    );
  }

  /// `Concept film · Demo synopsis`
  String get conceptFilmDemoSynopsis {
    return Intl.message(
      'Concept film · Demo synopsis',
      name: 'conceptFilmDemoSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `To watch`
  String get toWatch {
    return Intl.message('To watch', name: 'toWatch', desc: '', args: []);
  }

  /// `Watched`
  String get watched {
    return Intl.message('Watched', name: 'watched', desc: '', args: []);
  }

  /// `Favorites`
  String get favorites {
    return Intl.message('Favorites', name: 'favorites', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Active filter summary`
  String get activeFilterSummary {
    return Intl.message(
      'Active filter summary',
      name: 'activeFilterSummary',
      desc: '',
      args: [],
    );
  }

  /// `Feature label`
  String get featureLabel {
    return Intl.message(
      'Feature label',
      name: 'featureLabel',
      desc: '',
      args: [],
    );
  }

  /// `Personalized discovery headline`
  String get personalizedDiscoveryHeadline {
    return Intl.message(
      'Personalized discovery headline',
      name: 'personalizedDiscoveryHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Filter discovery description`
  String get filterDiscoveryDescription {
    return Intl.message(
      'Filter discovery description',
      name: 'filterDiscoveryDescription',
      desc: '',
      args: [],
    );
  }

  /// `you@example.com`
  String get accountEmailPlaceholder {
    return Intl.message(
      'you@example.com',
      name: 'accountEmailPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `alex@email.com`
  String get demoEmail {
    return Intl.message(
      'alex@email.com',
      name: 'demoEmail',
      desc: '',
      args: [],
    );
  }

  /// `Alex Morgan`
  String get demoName {
    return Intl.message('Alex Morgan', name: 'demoName', desc: '', args: []);
  }

  /// `Beyond the Dunes`
  String get movieBeyondDunes {
    return Intl.message(
      'Beyond the Dunes',
      name: 'movieBeyondDunes',
      desc: '',
      args: [],
    );
  }

  /// `Neon Afterglow`
  String get movieNeonAfterglow {
    return Intl.message(
      'Neon Afterglow',
      name: 'movieNeonAfterglow',
      desc: '',
      args: [],
    );
  }

  /// `The Last Orbit`
  String get movieLastOrbit {
    return Intl.message(
      'The Last Orbit',
      name: 'movieLastOrbit',
      desc: '',
      args: [],
    );
  }

  /// `Silent Tide`
  String get movieSilentTide {
    return Intl.message(
      'Silent Tide',
      name: 'movieSilentTide',
      desc: '',
      args: [],
    );
  }

  /// `Adventure`
  String get genreAdventure {
    return Intl.message(
      'Adventure',
      name: 'genreAdventure',
      desc: '',
      args: [],
    );
  }

  /// `Drama`
  String get genreDrama {
    return Intl.message('Drama', name: 'genreDrama', desc: '', args: []);
  }

  /// `{rating} / 10`
  String ratingOutOfTen(String rating) {
    return Intl.message(
      '$rating / 10',
      name: 'ratingOutOfTen',
      desc: '',
      args: [rating],
    );
  }

  /// `{count} ratings`
  String ratingCount(int count) {
    return Intl.message(
      '$count ratings',
      name: 'ratingCount',
      desc: '',
      args: [count],
    );
  }

  /// `{hours}h {minutes}m`
  String movieRuntime(int hours, int minutes) {
    return Intl.message(
      '${hours}h ${minutes}m',
      name: 'movieRuntime',
      desc: '',
      args: [hours, minutes],
    );
  }

  /// `{year} · {genre}`
  String releaseYearGenre(int year, String genre) {
    return Intl.message(
      '$year · $genre',
      name: 'releaseYearGenre',
      desc: '',
      args: [year, genre],
    );
  }

  /// `{rating}+`
  String ratingMinimum(String rating) {
    return Intl.message(
      '$rating+',
      name: 'ratingMinimum',
      desc: '',
      args: [rating],
    );
  }

  /// `{seconds}`
  String passwordResendCountdown(int seconds) {
    return Intl.message(
      '$seconds',
      name: 'passwordResendCountdown',
      desc: '',
      args: [seconds],
    );
  }

  /// `Lena Rivers`
  String get directorName {
    return Intl.message(
      'Lena Rivers',
      name: 'directorName',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglish {
    return Intl.message('English', name: 'languageEnglish', desc: '', args: []);
  }

  /// `Mira Solis`
  String get miraSolis {
    return Intl.message('Mira Solis', name: 'miraSolis', desc: '', args: []);
  }

  /// `Jonah Reed`
  String get jonahReed {
    return Intl.message('Jonah Reed', name: 'jonahReed', desc: '', args: []);
  }

  /// `Aya Chen`
  String get ayaChen {
    return Intl.message('Aya Chen', name: 'ayaChen', desc: '', args: []);
  }

  /// `As the traveler`
  String get asTheTraveler {
    return Intl.message(
      'As the traveler',
      name: 'asTheTraveler',
      desc: '',
      args: [],
    );
  }

  /// `On a world shaped by shifting sands, a young traveler follows a mysterious signal that could change the future of humanity.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.`
  String get beyondDunesSynopsis {
    return Intl.message(
      'On a world shaped by shifting sands, a young traveler follows a mysterious signal that could change the future of humanity.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.',
      name: 'beyondDunesSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `A missing photograph pulls a night-shift journalist into the neon-lit underworld of a city where every secret has a price.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.`
  String get neonAfterglowSynopsis {
    return Intl.message(
      'A missing photograph pulls a night-shift journalist into the neon-lit underworld of a city where every secret has a price.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.',
      name: 'neonAfterglowSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `Stranded beyond the edge of a fading solar system, an astronaut must choose between the way home and a discovery that changes everything.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.`
  String get lastOrbitSynopsis {
    return Intl.message(
      'Stranded beyond the edge of a fading solar system, an astronaut must choose between the way home and a discovery that changes everything.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.',
      name: 'lastOrbitSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `When a lighthouse keeper vanishes before a violent storm, his daughter returns to the coast to uncover what the island has kept hidden.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.`
  String get silentTideSynopsis {
    return Intl.message(
      'When a lighthouse keeper vanishes before a violent storm, his daughter returns to the coast to uncover what the island has kept hidden.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.',
      name: 'silentTideSynopsis',
      desc: '',
      args: [],
    );
  }

  /// `Mira Solis is a fictional performer created for Cinema Scope’s film concept.`
  String get conceptPersonBiography {
    return Intl.message(
      'Mira Solis is a fictional performer created for Cinema Scope’s film concept.',
      name: 'conceptPersonBiography',
      desc: '',
      args: [],
    );
  }

  /// `{count} movie credits`
  String personMovieCreditCount(int count) {
    return Intl.message(
      '$count movie credits',
      name: 'personMovieCreditCount',
      desc: '',
      args: [count],
    );
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `Guest`
  String get guest {
    return Intl.message('Guest', name: 'guest', desc: '', args: []);
  }

  /// `You are using a guest account.`
  String get guestAccount {
    return Intl.message(
      'You are using a guest account.',
      name: 'guestAccount',
      desc: '',
      args: [],
    );
  }

  /// `A guest will lose their lists.`
  String get guestLosesLists {
    return Intl.message(
      'A guest will lose their lists.',
      name: 'guestLosesLists',
      desc: '',
      args: [],
    );
  }

  /// `Log in again, then retry.`
  String get logInAgainRetry {
    return Intl.message(
      'Log in again, then retry.',
      name: 'logInAgainRetry',
      desc: '',
      args: [],
    );
  }

  /// `Password reset email sent.`
  String get resetEmailSent {
    return Intl.message(
      'Password reset email sent.',
      name: 'resetEmailSent',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong.',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Could not save your changes.`
  String get couldNotSave {
    return Intl.message(
      'Could not save your changes.',
      name: 'couldNotSave',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get changePassword {
    return Intl.message(
      'Change password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Log out?`
  String get logOutQuestion {
    return Intl.message('Log out?', name: 'logOutQuestion', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
