// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(version) =>
      "Cinema Scope ${version} · Made for movie lovers";

  static String m1(character) => "As ${character}";

  static String m2(email) => "To delete ${email}, confirm your password.";

  static String m3(number) => "Episode ${number}";

  static String m4(minutes) => "${minutes} min / episode";

  static String m5(number) => "EP ${number}";

  static String m6(count) =>
      "${Intl.plural(count, one: '1 Episode', other: '${count} Episodes')}";

  static String m7(count) =>
      "${Intl.plural(count, one: '1 episode in this season', other: '${count} episodes in this season')}";

  static String m8(count) => "${count} films";

  static String m9(name) => "GOOD EVENING, ${name}";

  static String m10(count) => "${count} movie credits";

  static String m11(hours, minutes) => "${hours}h ${minutes}m";

  static String m12(page) => "Page ${page}";

  static String m13(current, total) => "Page ${current} of ${total}";

  static String m14(seconds) => "${seconds}";

  static String m15(count) => "${count} movie credits";

  static String m16(count) => "${count} ratings";

  static String m17(rating) => "${rating}+";

  static String m18(rating) => "${rating} / 10";

  static String m19(year, genre) => "${year} · ${genre}";

  static String m20(seconds) => "Resend available in ${seconds} seconds";

  static String m21(minutes) => "${minutes} min";

  static String m22(number) => "Season ${number}";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 Season', other: '${count} Seasons')}";

  static String m24(count) =>
      "${Intl.plural(count, one: '1 title', other: '${count} titles')}";

  static String m25(rank) => "#${rank} TRENDING TODAY";

  static String m26(name) => "Welcome ${name}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aFreshStart": MessageLookupByLibrary.simpleMessage("A fresh start."),
    "aboutApp": MessageLookupByLibrary.simpleMessage("About Cinema Scope"),
    "aboutCredits": MessageLookupByLibrary.simpleMessage("About & credits"),
    "aboutThisSeason": MessageLookupByLibrary.simpleMessage(
      "About this season",
    ),
    "accountConfirmed": MessageLookupByLibrary.simpleMessage(
      "Account confirmed",
    ),
    "accountDeleted": MessageLookupByLibrary.simpleMessage(
      "Your account\nis deleted.",
    ),
    "accountDeletedUpper": MessageLookupByLibrary.simpleMessage(
      "ACCOUNT DELETED",
    ),
    "accountDeletion": MessageLookupByLibrary.simpleMessage("Account deletion"),
    "accountEmailPlaceholder": MessageLookupByLibrary.simpleMessage(
      "you@example.com",
    ),
    "accountReadyDiscover": MessageLookupByLibrary.simpleMessage(
      "Your account is ready. Discover your next great film.",
    ),
    "accountSection": MessageLookupByLibrary.simpleMessage("Account section"),
    "acting": MessageLookupByLibrary.simpleMessage("Acting"),
    "actionPermanent": MessageLookupByLibrary.simpleMessage(
      "This action is permanent.",
    ),
    "activeFilterSummary": MessageLookupByLibrary.simpleMessage(
      "Active filter summary",
    ),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allSet": MessageLookupByLibrary.simpleMessage("You’re all set."),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account? Log in",
    ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "alsoKnownAs": MessageLookupByLibrary.simpleMessage("Also known as"),
    "apiStates": MessageLookupByLibrary.simpleMessage("API states"),
    "appName": MessageLookupByLibrary.simpleMessage("Cinema Scope"),
    "appVersionMadeFor": m0,
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "applySort": MessageLookupByLibrary.simpleMessage("Apply sort"),
    "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
    "asCharacter": m1,
    "asTheTraveler": MessageLookupByLibrary.simpleMessage("As the traveler"),
    "atLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters",
    ),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters",
    ),
    "availableOn": MessageLookupByLibrary.simpleMessage("Available on"),
    "ayaChen": MessageLookupByLibrary.simpleMessage("Aya Chen"),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "backToLogIn": MessageLookupByLibrary.simpleMessage("Back to log in"),
    "backToMovie": MessageLookupByLibrary.simpleMessage("Back to movie"),
    "backToSignUp": MessageLookupByLibrary.simpleMessage("Back to sign up"),
    "beforeYouContinue": MessageLookupByLibrary.simpleMessage(
      "Before you continue",
    ),
    "beyondDunesSynopsis": MessageLookupByLibrary.simpleMessage(
      "On a world shaped by shifting sands, a young traveler follows a mysterious signal that could change the future of humanity.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.",
    ),
    "biography": MessageLookupByLibrary.simpleMessage("Biography"),
    "birthday": MessageLookupByLibrary.simpleMessage("Birthday"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelKeepAccount": MessageLookupByLibrary.simpleMessage(
      "Cancel and keep account",
    ),
    "cast": MessageLookupByLibrary.simpleMessage("Cast"),
    "castMember": MessageLookupByLibrary.simpleMessage("Cast member"),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change password"),
    "checkInternet": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection to discover more movies.",
    ),
    "checkYourInbox": MessageLookupByLibrary.simpleMessage("Check your inbox"),
    "checkYourInboxUpper": MessageLookupByLibrary.simpleMessage(
      "CHECK YOUR INBOX",
    ),
    "chooseStrongPassword": MessageLookupByLibrary.simpleMessage(
      "Choose a strong password to keep your account safe.",
    ),
    "cinemaTailoredToYou": MessageLookupByLibrary.simpleMessage(
      "A world of cinema, tailored to you.",
    ),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Coming soon"),
    "comingSoonOnTheAir": MessageLookupByLibrary.simpleMessage(
      "Coming soon / On the air",
    ),
    "conceptCast": MessageLookupByLibrary.simpleMessage("CONCEPT CAST"),
    "conceptFilmDemoPlayer": MessageLookupByLibrary.simpleMessage(
      "Concept film • demo player",
    ),
    "conceptFilmDemoSynopsis": MessageLookupByLibrary.simpleMessage(
      "Concept film · Demo synopsis",
    ),
    "conceptPersonBiography": MessageLookupByLibrary.simpleMessage(
      "Mira Solis is a fictional performer created for Cinema Scope’s film concept.",
    ),
    "confirmItsYou": MessageLookupByLibrary.simpleMessage("Confirm it’s you"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("Confirm password"),
    "confirmPasswordForEmail": m2,
    "confirmPasswordNext": MessageLookupByLibrary.simpleMessage(
      "You’ll confirm your password on the next step.",
    ),
    "confirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "Confirm your password",
    ),
    "couldNotLoadMovies": MessageLookupByLibrary.simpleMessage(
      "We couldn’t load the movies right now.",
    ),
    "couldNotOpenTrailer": MessageLookupByLibrary.simpleMessage(
      "Could not open the trailer",
    ),
    "couldNotRemove": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t remove it",
    ),
    "couldNotSave": MessageLookupByLibrary.simpleMessage(
      "Could not save your changes.",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(
      "Create an account",
    ),
    "createdBy": MessageLookupByLibrary.simpleMessage("CREATED BY"),
    "credits": MessageLookupByLibrary.simpleMessage("Credits"),
    "crew": MessageLookupByLibrary.simpleMessage("Crew"),
    "curatedForMovieNight": MessageLookupByLibrary.simpleMessage(
      "Curated for your next movie night",
    ),
    "curatedForYou": MessageLookupByLibrary.simpleMessage("CURATED FOR YOU"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "deathday": MessageLookupByLibrary.simpleMessage("Deathday"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete account"),
    "deleteAccountExplanation": MessageLookupByLibrary.simpleMessage(
      "Deleting your account removes your profile, saved movies and account data.",
    ),
    "deleteAccountQuestion": MessageLookupByLibrary.simpleMessage(
      "Delete account?",
    ),
    "deletionDemoComplete": MessageLookupByLibrary.simpleMessage(
      "This completes the account-deletion demo. No real account or data was deleted.",
    ),
    "demoEmail": MessageLookupByLibrary.simpleMessage("alex@email.com"),
    "demoMarkVerified": MessageLookupByLibrary.simpleMessage(
      "Demo: mark email as verified",
    ),
    "demoName": MessageLookupByLibrary.simpleMessage("Alex Morgan"),
    "demoNoRealDeletion": MessageLookupByLibrary.simpleMessage(
      "Demo only · no real account or data is deleted.",
    ),
    "department": MessageLookupByLibrary.simpleMessage("Department"),
    "designPreviewOnly": MessageLookupByLibrary.simpleMessage(
      "Design preview • not an in-app setting",
    ),
    "didNotReceiveEmail": MessageLookupByLibrary.simpleMessage(
      "Didn’t receive it?",
    ),
    "didntGetItResend": MessageLookupByLibrary.simpleMessage(
      "Didn’t get it? You can send a new link now.",
    ),
    "director": MessageLookupByLibrary.simpleMessage("DIRECTOR"),
    "directorName": MessageLookupByLibrary.simpleMessage("Lena Rivers"),
    "discoverRemarkableFilms": MessageLookupByLibrary.simpleMessage(
      "Discover remarkable films, hidden gems and your next all-time favorite.",
    ),
    "discoveryFilterDescription": MessageLookupByLibrary.simpleMessage(
      "Find the kind of story you’re in the mood for.",
    ),
    "discoveryNeedsInternet": MessageLookupByLibrary.simpleMessage(
      "Discovery needs an internet connection.",
    ),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit profile"),
    "editProfileDemoHint": MessageLookupByLibrary.simpleMessage(
      "Demo: tap your name to preview an edit. No changes are saved.",
    ),
    "emailAddress": MessageLookupByLibrary.simpleMessage("Email address"),
    "emailReadOnly": MessageLookupByLibrary.simpleMessage(
      "Email address · read only",
    ),
    "emailVerified": MessageLookupByLibrary.simpleMessage("Email verified."),
    "emailVerifiedPleaseLogin": MessageLookupByLibrary.simpleMessage(
      "Email verified. Please log in.",
    ),
    "emptyWatchlistDescription": MessageLookupByLibrary.simpleMessage(
      "Save a film to To watch and build a movie night worth looking forward to.",
    ),
    "emptyWatchlistTitle": MessageLookupByLibrary.simpleMessage(
      "Your next story starts here.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterPasswordToContinue": MessageLookupByLibrary.simpleMessage(
      "Enter your password to continue.",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "episodeLabel": m3,
    "episodeRuntime": m4,
    "episodeShort": m5,
    "episodes": MessageLookupByLibrary.simpleMessage("Episodes"),
    "episodesCount": m6,
    "episodesInSeason": m7,
    "expiredActionCode": MessageLookupByLibrary.simpleMessage(
      "This link has expired. Please request a new one.",
    ),
    "fairStrength": MessageLookupByLibrary.simpleMessage("Fair"),
    "favorites": MessageLookupByLibrary.simpleMessage("Favorites"),
    "featureLabel": MessageLookupByLibrary.simpleMessage("Feature label"),
    "featuredFilm": MessageLookupByLibrary.simpleMessage("FEATURED FILM"),
    "female": MessageLookupByLibrary.simpleMessage("Female"),
    "filmCount": m8,
    "filmography": MessageLookupByLibrary.simpleMessage("Filmography"),
    "filterDiscoveryDescription": MessageLookupByLibrary.simpleMessage(
      "Filter discovery description",
    ),
    "findNextFavorite": MessageLookupByLibrary.simpleMessage(
      "Find your next favorite.",
    ),
    "findNextFilmKeepFavorites": MessageLookupByLibrary.simpleMessage(
      "Find your next film. Keep the ones you love close.",
    ),
    "findNextObsession": MessageLookupByLibrary.simpleMessage(
      "Find your next obsession.",
    ),
    "findNextOneHome": MessageLookupByLibrary.simpleMessage(
      "Find your next one on Home.",
    ),
    "findTrailersOnYoutube": MessageLookupByLibrary.simpleMessage(
      "Find trailers on YouTube",
    ),
    "finishedThisStory": MessageLookupByLibrary.simpleMessage(
      "You’ve finished this story.",
    ),
    "followEmailLink": MessageLookupByLibrary.simpleMessage(
      "Follow the link in your email to choose a new password. The link expires in 15 minutes.",
    ),
    "followVerificationEmailLink": MessageLookupByLibrary.simpleMessage(
      "Follow the link in your email to verify your account. The link expires in 15 minutes.",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot password?"),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "No worries. Enter your email and we’ll send you a secure password reset link.",
    ),
    "forgotYourPassword": MessageLookupByLibrary.simpleMessage(
      "Forgot your\npassword?",
    ),
    "fourFilmsFourWorlds": MessageLookupByLibrary.simpleMessage(
      "Four films. Four worlds to get lost in.",
    ),
    "freshStart": MessageLookupByLibrary.simpleMessage("A fresh start."),
    "fullName": MessageLookupByLibrary.simpleMessage("Full name"),
    "gender": MessageLookupByLibrary.simpleMessage("Gender"),
    "genre": MessageLookupByLibrary.simpleMessage("Genre"),
    "genreAdventure": MessageLookupByLibrary.simpleMessage("Adventure"),
    "genreDrama": MessageLookupByLibrary.simpleMessage("Drama"),
    "glimpseOfStory": MessageLookupByLibrary.simpleMessage(
      "A glimpse of the story",
    ),
    "goodEvening": m9,
    "goodFilmsSaved": MessageLookupByLibrary.simpleMessage(
      "Good films. Saved for a great night.",
    ),
    "goodStoriesAreWaiting": MessageLookupByLibrary.simpleMessage(
      "Good stories are waiting for you.",
    ),
    "goodStoriesWaiting": MessageLookupByLibrary.simpleMessage(
      "Good stories are waiting for you.",
    ),
    "google": MessageLookupByLibrary.simpleMessage("Google"),
    "guest": MessageLookupByLibrary.simpleMessage("Guest"),
    "guestAccount": MessageLookupByLibrary.simpleMessage(
      "You are using a guest account.",
    ),
    "guestLosesLists": MessageLookupByLibrary.simpleMessage(
      "A guest will lose their lists.",
    ),
    "guestStars": MessageLookupByLibrary.simpleMessage("Guest stars"),
    "highestRated": MessageLookupByLibrary.simpleMessage("Highest rated"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homepage": MessageLookupByLibrary.simpleMessage("Homepage"),
    "imdbId": MessageLookupByLibrary.simpleMessage("IMDb ID"),
    "invalidActionCode": MessageLookupByLibrary.simpleMessage(
      "This link is invalid or has already been used.",
    ),
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "The email address is not valid.",
    ),
    "invalidResetLink": MessageLookupByLibrary.simpleMessage(
      "This link is invalid. Please request a new one.",
    ),
    "invalidTrailerLink": MessageLookupByLibrary.simpleMessage(
      "Invalid trailer link",
    ),
    "jonahReed": MessageLookupByLibrary.simpleMessage("Jonah Reed"),
    "keepMovieEasyToFind": MessageLookupByLibrary.simpleMessage(
      "Keep your next movie easy to find.",
    ),
    "keepMyAccount": MessageLookupByLibrary.simpleMessage("Keep my account"),
    "knownFor": MessageLookupByLibrary.simpleMessage("Known for"),
    "language": MessageLookupByLibrary.simpleMessage("LANGUAGE"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "lastOrbitSynopsis": MessageLookupByLibrary.simpleMessage(
      "Stranded beyond the edge of a fading solar system, an astronaut must choose between the way home and a discovery that changes everything.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.",
    ),
    "lessScrollingMoreStories": MessageLookupByLibrary.simpleMessage(
      "Less scrolling.\nMore great stories.",
    ),
    "library": MessageLookupByLibrary.simpleMessage("Library"),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "loadingDetails": MessageLookupByLibrary.simpleMessage("Loading details…"),
    "loadingMovieDetails": MessageLookupByLibrary.simpleMessage(
      "Loading movie details…",
    ),
    "loadingMovies": MessageLookupByLibrary.simpleMessage("Loading movies…"),
    "loadingPersonDetails": MessageLookupByLibrary.simpleMessage(
      "Loading person details…",
    ),
    "loadingResults": MessageLookupByLibrary.simpleMessage("Loading results…"),
    "loadingTvDetails": MessageLookupByLibrary.simpleMessage(
      "Loading TV show details…",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("Log in"),
    "logInAgainRetry": MessageLookupByLibrary.simpleMessage(
      "Log in again, then retry.",
    ),
    "logInAndReturnToCinema": MessageLookupByLibrary.simpleMessage(
      "Log in and get back to great cinema.",
    ),
    "logInWithSpacing": MessageLookupByLibrary.simpleMessage("  Log in"),
    "logOut": MessageLookupByLibrary.simpleMessage("Log out"),
    "logOutQuestion": MessageLookupByLibrary.simpleMessage("Log out?"),
    "logoAttribution": MessageLookupByLibrary.simpleMessage(
      "Logo & attribution guidelines",
    ),
    "lookingGood": MessageLookupByLibrary.simpleMessage("Looking good."),
    "madeForMovieLovers": MessageLookupByLibrary.simpleMessage(
      "Made for movie lovers.",
    ),
    "madeForMovieNights": MessageLookupByLibrary.simpleMessage(
      "MADE FOR MOVIE NIGHTS",
    ),
    "makeItYours": MessageLookupByLibrary.simpleMessage("Make it yours"),
    "male": MessageLookupByLibrary.simpleMessage("Male"),
    "markWatched": MessageLookupByLibrary.simpleMessage("Mark watched"),
    "mediumStrength": MessageLookupByLibrary.simpleMessage("Medium"),
    "minimumRating": MessageLookupByLibrary.simpleMessage("Minimum rating"),
    "miraSolis": MessageLookupByLibrary.simpleMessage("Mira Solis"),
    "mostPopular": MessageLookupByLibrary.simpleMessage("Most popular"),
    "movie": MessageLookupByLibrary.simpleMessage("Movie"),
    "movieBeyondDunes": MessageLookupByLibrary.simpleMessage(
      "Beyond the Dunes",
    ),
    "movieCredits": m10,
    "movieDataProvider": MessageLookupByLibrary.simpleMessage(
      "MOVIE DATA PROVIDER",
    ),
    "movieLastOrbit": MessageLookupByLibrary.simpleMessage("The Last Orbit"),
    "movieLovingIdentity": MessageLookupByLibrary.simpleMessage(
      "Your movie-loving identity.",
    ),
    "movieNeonAfterglow": MessageLookupByLibrary.simpleMessage(
      "Neon Afterglow",
    ),
    "movieRuntime": m11,
    "movieSilentTide": MessageLookupByLibrary.simpleMessage("Silent Tide"),
    "movies": MessageLookupByLibrary.simpleMessage("Movies"),
    "mystery": MessageLookupByLibrary.simpleMessage("Mystery"),
    "neonAfterglowSynopsis": MessageLookupByLibrary.simpleMessage(
      "A missing photograph pulls a night-shift journalist into the neon-lit underworld of a city where every secret has a price.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.",
    ),
    "networkRequestFailed": MessageLookupByLibrary.simpleMessage(
      "Network error. Please check your internet connection.",
    ),
    "newPassword": MessageLookupByLibrary.simpleMessage("New password"),
    "newToAppCreateAccount": MessageLookupByLibrary.simpleMessage(
      "New to Cinema Scope? Create an account",
    ),
    "newToCinemaScope": MessageLookupByLibrary.simpleMessage(
      "New to Cinema scope?  ",
    ),
    "newestRelease": MessageLookupByLibrary.simpleMessage("Newest release"),
    "nextFavoriteSeries": MessageLookupByLibrary.simpleMessage(
      "YOUR NEXT FAVORITE SERIES",
    ),
    "noCastInfo": MessageLookupByLibrary.simpleMessage(
      "No cast information available",
    ),
    "noCredits": MessageLookupByLibrary.simpleMessage("No credits available"),
    "noEmailAppFound": MessageLookupByLibrary.simpleMessage(
      "No email app found",
    ),
    "noEmailSentDemo": MessageLookupByLibrary.simpleMessage(
      "No email is sent from this prototype.",
    ),
    "noEpisodes": MessageLookupByLibrary.simpleMessage(
      "No episodes available.",
    ),
    "noGenres": MessageLookupByLibrary.simpleMessage("No genres available"),
    "noMatchDescription": MessageLookupByLibrary.simpleMessage(
      "We couldn’t find a match. Try another title, a different genre, or clear your filters.",
    ),
    "noMatchHeadline": MessageLookupByLibrary.simpleMessage(
      "No plot twists here.",
    ),
    "noMatchTitle": MessageLookupByLibrary.simpleMessage(
      "A movie from another universe",
    ),
    "noOverview": MessageLookupByLibrary.simpleMessage(
      "No overview available.",
    ),
    "noProductionInfo": MessageLookupByLibrary.simpleMessage(
      "No production information available",
    ),
    "noResultsFound": MessageLookupByLibrary.simpleMessage("No results found"),
    "noSeasons": MessageLookupByLibrary.simpleMessage("No seasons available"),
    "noSimilarMovies": MessageLookupByLibrary.simpleMessage(
      "No similar movies available",
    ),
    "noSimilarTvShows": MessageLookupByLibrary.simpleMessage(
      "No similar TV shows available",
    ),
    "noTrailerAvailable": MessageLookupByLibrary.simpleMessage(
      "No trailer available",
    ),
    "noTrailerForMovie": MessageLookupByLibrary.simpleMessage(
      "There isn’t a trailer for this movie yet.",
    ),
    "noTrailerForTvShow": MessageLookupByLibrary.simpleMessage(
      "Trailer is not available for this TV show",
    ),
    "noVideoAttached": MessageLookupByLibrary.simpleMessage(
      "No video is attached. Player controls are shown for layout only.",
    ),
    "nonBinary": MessageLookupByLibrary.simpleMessage("Non-binary"),
    "notSpecified": MessageLookupByLibrary.simpleMessage("Not specified"),
    "notVerifiedYet": MessageLookupByLibrary.simpleMessage(
      "Not verified yet. Open the email link and try again.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage("Nothing here yet"),
    "numberAndSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "A number and a special character",
    ),
    "offline": MessageLookupByLibrary.simpleMessage("You’re offline"),
    "onTheAir": MessageLookupByLibrary.simpleMessage("On the air"),
    "openEmail": MessageLookupByLibrary.simpleMessage("Open email"),
    "openEmailLink": MessageLookupByLibrary.simpleMessage(
      "Open the link in your inbox, then return here.",
    ),
    "orContinueWith": MessageLookupByLibrary.simpleMessage("or continue with"),
    "pageNumber": m12,
    "pageOfTotal": m13,
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordChangedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Password changed successfully",
    ),
    "passwordRequirements": MessageLookupByLibrary.simpleMessage(
      "Use at least 8 characters, a number and a symbol.",
    ),
    "passwordResendCountdown": m14,
    "passwordUpdated": MessageLookupByLibrary.simpleMessage(
      "Your password has been updated.",
    ),
    "passwordUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Your password has been updated. Log in and get back to great cinema.",
    ),
    "personDetails": MessageLookupByLibrary.simpleMessage("Person details"),
    "personMovieCreditCount": m15,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Personal information",
    ),
    "personalizedDiscoveryHeadline": MessageLookupByLibrary.simpleMessage(
      "Personalized discovery headline",
    ),
    "placeOfBirth": MessageLookupByLibrary.simpleMessage("Place of birth"),
    "pleaseTryAgain": MessageLookupByLibrary.simpleMessage("Please try again."),
    "plotTwist": MessageLookupByLibrary.simpleMessage("A little plot twist"),
    "popularRightNow": MessageLookupByLibrary.simpleMessage(
      "Popular right now",
    ),
    "popularity": MessageLookupByLibrary.simpleMessage("Popularity"),
    "previewLoadingStates": MessageLookupByLibrary.simpleMessage(
      "Preview the movie-loading and connection states. Loading, error and offline examples.",
    ),
    "privacyNotice": MessageLookupByLibrary.simpleMessage("Privacy notice"),
    "privacySecurity": MessageLookupByLibrary.simpleMessage(
      "Privacy & security",
    ),
    "production": MessageLookupByLibrary.simpleMessage("PRODUCTION"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileChangesSaved": MessageLookupByLibrary.simpleMessage(
      "Your profile changes have been saved in this prototype.",
    ),
    "profileInformation": MessageLookupByLibrary.simpleMessage(
      "Profile information",
    ),
    "prototypeDataDisclosure": MessageLookupByLibrary.simpleMessage(
      "Prototype data disclosure",
    ),
    "prototypeDemo": MessageLookupByLibrary.simpleMessage("PROTOTYPE / DEMO"),
    "prototypeDemoConfirmation": MessageLookupByLibrary.simpleMessage(
      "Prototype / demo confirmation",
    ),
    "prototypeNotLive": MessageLookupByLibrary.simpleMessage(
      "This is a product prototype, not a live service.",
    ),
    "prototypePrivacySecurity": MessageLookupByLibrary.simpleMessage(
      "Prototype demo · Review privacy & security",
    ),
    "ratingCount": m16,
    "ratingMinimum": m17,
    "ratingOutOfTen": m18,
    "readFullSynopsis": MessageLookupByLibrary.simpleMessage(
      "Read full synopsis",
    ),
    "readMore": MessageLookupByLibrary.simpleMessage("Read more"),
    "recentlyAdded": MessageLookupByLibrary.simpleMessage("Recently added"),
    "refineYourScene": MessageLookupByLibrary.simpleMessage(
      "Refine your scene",
    ),
    "releaseDateUnknown": MessageLookupByLibrary.simpleMessage(
      "Release date unknown",
    ),
    "releaseYear": MessageLookupByLibrary.simpleMessage("Release year"),
    "releaseYearGenre": m19,
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "Remember your password? Log in",
    ),
    "rememberYourPasswordLogin": MessageLookupByLibrary.simpleMessage(
      "Remember your password? Log in",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Remove"),
    "removedFromToWatch": MessageLookupByLibrary.simpleMessage(
      "Removed from To watch",
    ),
    "resendAvailableIn": m20,
    "resendEmail": MessageLookupByLibrary.simpleMessage("Resend email"),
    "resetAll": MessageLookupByLibrary.simpleMessage("Reset all"),
    "resetEmailSent": MessageLookupByLibrary.simpleMessage(
      "Password reset email sent.",
    ),
    "resetLinkSentTo": MessageLookupByLibrary.simpleMessage(
      "We sent a password reset link to",
    ),
    "resetPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "No worries. Enter your email and we’ll send you a secure password reset link.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "reviewAccountDeletion": MessageLookupByLibrary.simpleMessage(
      "Review account deletion",
    ),
    "reviewDeletion": MessageLookupByLibrary.simpleMessage(
      "Review what will be removed before confirming",
    ),
    "runtimeMinutes": m21,
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveFilmsForLater": MessageLookupByLibrary.simpleMessage(
      "Save the films that catch your eye. Make every movie night a good one.",
    ),
    "saved": MessageLookupByLibrary.simpleMessage("SAVED"),
    "savedItem": MessageLookupByLibrary.simpleMessage("Saved"),
    "savedMoviesUnchanged": MessageLookupByLibrary.simpleMessage(
      "Your saved movies haven’t changed.",
    ),
    "sciFi": MessageLookupByLibrary.simpleMessage("Sci-fi"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "seasonLabel": m22,
    "seasons": MessageLookupByLibrary.simpleMessage("Seasons"),
    "seasonsCount": m23,
    "secureAccountEndlessStories": MessageLookupByLibrary.simpleMessage(
      "SECURE ACCOUNT. ENDLESS STORIES.",
    ),
    "seeAll": MessageLookupByLibrary.simpleMessage("See all"),
    "sendResetLink": MessageLookupByLibrary.simpleMessage("Send reset link"),
    "showLess": MessageLookupByLibrary.simpleMessage("Show less"),
    "silentTideSynopsis": MessageLookupByLibrary.simpleMessage(
      "When a lighthouse keeper vanishes before a violent storm, his daughter returns to the coast to uncover what the island has kept hidden.\n\nEvery choice carries a cost. As loyalties are tested and the stakes grow, the characters must decide what they are willing to risk for the people and places they call home.\n\nA character-driven story about courage, belonging and the unexpected connections that change a life.",
    ),
    "similarMovies": MessageLookupByLibrary.simpleMessage("Similar movies"),
    "similarTvShows": MessageLookupByLibrary.simpleMessage("Similar TV shows"),
    "simulatedValidation": MessageLookupByLibrary.simpleMessage(
      "Demo: tap the field to enter a simulated valid password.",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "sortBy": MessageLookupByLibrary.simpleMessage("Sort by"),
    "sortYourLibrary": MessageLookupByLibrary.simpleMessage(
      "Sort your library",
    ),
    "startYourStory": MessageLookupByLibrary.simpleMessage("Start your story."),
    "strongPassword": MessageLookupByLibrary.simpleMessage("Strong password"),
    "strongStrength": MessageLookupByLibrary.simpleMessage("Strong"),
    "supportingCast": MessageLookupByLibrary.simpleMessage("Supporting cast"),
    "swipeHint": MessageLookupByLibrary.simpleMessage("Swipe to remove"),
    "swipeToRemoveHint": MessageLookupByLibrary.simpleMessage(
      "Swipe left on a movie to remove it.",
    ),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "theFullStory": MessageLookupByLibrary.simpleMessage("The full story"),
    "theStory": MessageLookupByLibrary.simpleMessage("The story"),
    "thriller": MessageLookupByLibrary.simpleMessage("Thriller"),
    "titleAZ": MessageLookupByLibrary.simpleMessage("Title A–Z"),
    "titlesCount": m24,
    "tmdbDisclaimer": MessageLookupByLibrary.simpleMessage(
      "This product uses the TMDB API but is not endorsed or certified by TMDB.",
    ),
    "toWatch": MessageLookupByLibrary.simpleMessage("To watch"),
    "tonightsPicks": MessageLookupByLibrary.simpleMessage("Tonight’s picks"),
    "tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many attempts. Please try again later.",
    ),
    "topRated": MessageLookupByLibrary.simpleMessage("Top Rated"),
    "totalRuntime": MessageLookupByLibrary.simpleMessage("Total runtime"),
    "trailer": MessageLookupByLibrary.simpleMessage("Trailer"),
    "trailerAvailabilityNote": MessageLookupByLibrary.simpleMessage(
      "Trailer availability depends on the movie source.",
    ),
    "trendingToday": m25,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "tvSeries": MessageLookupByLibrary.simpleMessage("TV SERIES"),
    "tvShow": MessageLookupByLibrary.simpleMessage("TV show"),
    "tvShows": MessageLookupByLibrary.simpleMessage("TV Shows"),
    "undo": MessageLookupByLibrary.simpleMessage("Undo"),
    "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unknownDepartment": MessageLookupByLibrary.simpleMessage(
      "Unknown department",
    ),
    "unknownDuration": MessageLookupByLibrary.simpleMessage("Unknown duration"),
    "unknownStatus": MessageLookupByLibrary.simpleMessage("Unknown status"),
    "updatePassword": MessageLookupByLibrary.simpleMessage("Update password"),
    "userNotFound": MessageLookupByLibrary.simpleMessage(
      "No account found with this email.",
    ),
    "verificationEmailSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Verification email sent successfully.",
    ),
    "verificationFailed": MessageLookupByLibrary.simpleMessage(
      "Verification failed. Please try again.",
    ),
    "verificationLinkExpired": MessageLookupByLibrary.simpleMessage(
      "This link is invalid or expired. Please request a new one.",
    ),
    "verificationLinkSentTo": MessageLookupByLibrary.simpleMessage(
      "We sent a verification link to",
    ),
    "verificationSimulated": MessageLookupByLibrary.simpleMessage(
      "Demo: verification is simulated in this prototype.",
    ),
    "verifyYourEmail": MessageLookupByLibrary.simpleMessage(
      "Verify your email.",
    ),
    "viewDemoProfile": MessageLookupByLibrary.simpleMessage(
      "View your demo name and email address, or preview an edit.",
    ),
    "viewDetails": MessageLookupByLibrary.simpleMessage("View details"),
    "viewFilm": MessageLookupByLibrary.simpleMessage("View film"),
    "viewShow": MessageLookupByLibrary.simpleMessage("View show"),
    "visitTmdb": MessageLookupByLibrary.simpleMessage(
      "Visit The Movie Database",
    ),
    "watchTrailer": MessageLookupByLibrary.simpleMessage("Watch trailer"),
    "watched": MessageLookupByLibrary.simpleMessage("Watched"),
    "watchedRecently": MessageLookupByLibrary.simpleMessage("Watched recently"),
    "weakPassword": MessageLookupByLibrary.simpleMessage(
      "The password is too weak. Please choose a stronger one.",
    ),
    "weakStrength": MessageLookupByLibrary.simpleMessage("Weak"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome back."),
    "welcomeUser": m26,
    "whatsYourScene": MessageLookupByLibrary.simpleMessage(
      "What’s your scene?",
    ),
    "worldOfStories": MessageLookupByLibrary.simpleMessage(
      "A WORLD OF STORIES",
    ),
    "youAreAllSet": MessageLookupByLibrary.simpleMessage("You’re all set."),
    "youCanStillExplore": MessageLookupByLibrary.simpleMessage(
      "You can still explore the movie details.",
    ),
    "yourAccountYourChoices": MessageLookupByLibrary.simpleMessage(
      "Your account, your choices",
    ),
    "yourLibrary": MessageLookupByLibrary.simpleMessage("Your library"),
    "yourNextChapter": MessageLookupByLibrary.simpleMessage(
      "YOUR NEXT CHAPTER STARTS HERE",
    ),
    "yourSpace": MessageLookupByLibrary.simpleMessage("Your space"),
    "yourTasteYourWatchlist": MessageLookupByLibrary.simpleMessage(
      "Your taste.\nYour watchlist.",
    ),
    "yourWatchlist": MessageLookupByLibrary.simpleMessage("Your watchlist"),
    "youreAllSet": MessageLookupByLibrary.simpleMessage("YOU’RE ALL SET"),
  };
}
