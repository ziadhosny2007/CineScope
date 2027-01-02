// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(version) => "سينما سكوب ${version} · لعشاق الأفلام";

  static String m1(character) => "بدور ${character}";

  static String m2(email) => "لحذف الحساب ${email}، أكّد كلمة المرور.";

  static String m3(number) => "الحلقة ${number}";

  static String m4(minutes) => "${minutes} د / حلقة";

  static String m5(number) => "ح ${number}";

  static String m6(count) =>
      "${Intl.plural(count, zero: 'لا توجد حلقات', one: 'حلقة واحدة', two: 'حلقتان', few: '${count} حلقات', many: '${count} حلقة', other: '${count} حلقة')}";

  static String m7(count) =>
      "${Intl.plural(count, zero: 'لا توجد حلقات في هذا الموسم', one: 'حلقة واحدة في هذا الموسم', two: 'حلقتان في هذا الموسم', few: '${count} حلقات في هذا الموسم', many: '${count} حلقة في هذا الموسم', other: '${count} حلقة في هذا الموسم')}";

  static String m8(count) => "${count} أفلام";

  static String m9(name) => "مساء الخير، ${name}";

  static String m10(count) => "${count} أعمال سينمائية";

  static String m11(hours, minutes) => "${hours} س ${minutes} د";

  static String m12(page) => "صفحة ${page}";

  static String m13(current, total) => "صفحة ${current} من ${total}";

  static String m14(seconds) => "${seconds}";

  static String m15(count) => "${count} عمل سينمائي";

  static String m16(count) => "${count} تقييم";

  static String m17(rating) => "${rating}+";

  static String m18(rating) => "${rating} / 10";

  static String m19(year, genre) => "${year} · ${genre}";

  static String m20(seconds) => "يمكنك إعادة الإرسال خلال ${seconds} ثانية";

  static String m21(minutes) => "${minutes} د";

  static String m22(number) => "الموسم ${number}";

  static String m23(count) =>
      "${Intl.plural(count, zero: 'لا توجد مواسم', one: 'موسم واحد', two: 'موسمان', few: '${count} مواسم', many: '${count} موسمًا', other: '${count} موسم')}";

  static String m24(count) =>
      "${Intl.plural(count, zero: 'لا توجد أعمال', one: 'عمل واحد', two: 'عملان', few: '${count} أعمال', many: '${count} عملًا', other: '${count} عمل')}";

  static String m25(rank) => "رقم ${rank} في رائج اليوم";

  static String m26(name) => "أهلًا ${name}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aFreshStart": MessageLookupByLibrary.simpleMessage("بداية جديدة."),
    "aboutApp": MessageLookupByLibrary.simpleMessage("حول سينما سكوب"),
    "aboutCredits": MessageLookupByLibrary.simpleMessage(
      "حول التطبيق والاعتمادات",
    ),
    "aboutThisSeason": MessageLookupByLibrary.simpleMessage("عن هذا الموسم"),
    "accountConfirmed": MessageLookupByLibrary.simpleMessage("تم تأكيد الحساب"),
    "accountDeleted": MessageLookupByLibrary.simpleMessage("تم\nحذف حسابك."),
    "accountDeletedUpper": MessageLookupByLibrary.simpleMessage(
      "تم حذف الحساب",
    ),
    "accountDeletion": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "accountEmailPlaceholder": MessageLookupByLibrary.simpleMessage(
      "you@example.com",
    ),
    "accountReadyDiscover": MessageLookupByLibrary.simpleMessage(
      "أصبح حسابك جاهزًا. اكتشف فيلمك الرائع القادم.",
    ),
    "accountSection": MessageLookupByLibrary.simpleMessage("قسم الحساب"),
    "acting": MessageLookupByLibrary.simpleMessage("التمثيل"),
    "actionPermanent": MessageLookupByLibrary.simpleMessage(
      "هذا الإجراء نهائي.",
    ),
    "activeFilterSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص عوامل التصفية النشطة",
    ),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "allSet": MessageLookupByLibrary.simpleMessage("أصبحت جاهزًا!"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟ تسجيل الدخول",
    ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟",
    ),
    "alsoKnownAs": MessageLookupByLibrary.simpleMessage("معروف أيضًا باسم"),
    "apiStates": MessageLookupByLibrary.simpleMessage("حالات API"),
    "appName": MessageLookupByLibrary.simpleMessage("سينما سكوب"),
    "appVersionMadeFor": m0,
    "appearance": MessageLookupByLibrary.simpleMessage("المظهر"),
    "applySort": MessageLookupByLibrary.simpleMessage("تطبيق الترتيب"),
    "arabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "asCharacter": m1,
    "asTheTraveler": MessageLookupByLibrary.simpleMessage("بدور المسافر"),
    "atLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "8 أحرف على الأقل",
    ),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "8 أحرف على الأقل",
    ),
    "availableOn": MessageLookupByLibrary.simpleMessage("متوفر على"),
    "ayaChen": MessageLookupByLibrary.simpleMessage("آيا تشين"),
    "back": MessageLookupByLibrary.simpleMessage("رجوع"),
    "backToLogIn": MessageLookupByLibrary.simpleMessage(
      "العودة إلى تسجيل الدخول",
    ),
    "backToMovie": MessageLookupByLibrary.simpleMessage("العودة إلى الفيلم"),
    "backToSignUp": MessageLookupByLibrary.simpleMessage(
      "العودة إلى إنشاء الحساب",
    ),
    "beforeYouContinue": MessageLookupByLibrary.simpleMessage("قبل المتابعة"),
    "beyondDunesSynopsis": MessageLookupByLibrary.simpleMessage(
      "في عالم تشكّلت ملامحه بفعل الرمال المتحركة، يتبع مسافر شاب إشارة غامضة قد تغيّر مستقبل البشرية.\n\nلكل اختيار ثمن. ومع اختبار الولاءات وتصاعد المخاطر، يتعين على الشخصيات تحديد ما هي مستعدة للتضحية به من أجل الأشخاص والأماكن التي تعتبرها موطنًا لها.\n\nحكاية تتمحور حول الشخصيات، وتتناول الشجاعة والانتماء والروابط غير المتوقعة التي تغيّر مجرى الحياة.",
    ),
    "biography": MessageLookupByLibrary.simpleMessage("السيرة الذاتية"),
    "birthday": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "cancelKeepAccount": MessageLookupByLibrary.simpleMessage(
      "إلغاء والاحتفاظ بالحساب",
    ),
    "cast": MessageLookupByLibrary.simpleMessage("طاقم التمثيل"),
    "castMember": MessageLookupByLibrary.simpleMessage(
      "أحد أفراد طاقم التمثيل",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
    "checkInternet": MessageLookupByLibrary.simpleMessage(
      "تحقق من اتصالك بالإنترنت لاكتشاف المزيد من الأفلام.",
    ),
    "checkYourInbox": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الوارد",
    ),
    "checkYourInboxUpper": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الوارد",
    ),
    "chooseStrongPassword": MessageLookupByLibrary.simpleMessage(
      "اختر كلمة مرور قوية للحفاظ على أمان حسابك.",
    ),
    "cinemaTailoredToYou": MessageLookupByLibrary.simpleMessage(
      "عالم من السينما، مصمم ليناسب ذوقك.",
    ),
    "comingSoon": MessageLookupByLibrary.simpleMessage("قريبًا"),
    "comingSoonOnTheAir": MessageLookupByLibrary.simpleMessage(
      "قريبًا / يُعرض حاليًا",
    ),
    "conceptCast": MessageLookupByLibrary.simpleMessage("طاقم تمثيل تجريبي"),
    "conceptFilmDemoPlayer": MessageLookupByLibrary.simpleMessage(
      "فيلم تجريبي • مشغل توضيحي",
    ),
    "conceptFilmDemoSynopsis": MessageLookupByLibrary.simpleMessage(
      "فيلم تجريبي · ملخص توضيحي",
    ),
    "conceptPersonBiography": MessageLookupByLibrary.simpleMessage(
      "ميرا سوليس ممثلة خيالية ابتُكرت ضمن التصور السينمائي لتطبيق سينما سكوب.",
    ),
    "confirmItsYou": MessageLookupByLibrary.simpleMessage("تأكيد هويتك"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "confirmPasswordForEmail": m2,
    "confirmPasswordNext": MessageLookupByLibrary.simpleMessage(
      "ستحتاج إلى تأكيد كلمة المرور في الخطوة التالية.",
    ),
    "confirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "أعد إدخال كلمة المرور",
    ),
    "couldNotLoadMovies": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل الأفلام في الوقت الحالي.",
    ),
    "couldNotOpenTrailer": MessageLookupByLibrary.simpleMessage(
      "تعذر فتح الإعلان",
    ),
    "couldNotRemove": MessageLookupByLibrary.simpleMessage("تعذرت الإزالة"),
    "couldNotSave": MessageLookupByLibrary.simpleMessage("تعذر حفظ التغييرات."),
    "createAnAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "createdBy": MessageLookupByLibrary.simpleMessage("من إبداع"),
    "credits": MessageLookupByLibrary.simpleMessage("الأعمال"),
    "crew": MessageLookupByLibrary.simpleMessage("طاقم العمل"),
    "curatedForMovieNight": MessageLookupByLibrary.simpleMessage(
      "اختيارات مميزة لليلة السينمائية القادمة",
    ),
    "curatedForYou": MessageLookupByLibrary.simpleMessage("مختارة لك"),
    "dark": MessageLookupByLibrary.simpleMessage("داكن"),
    "deathday": MessageLookupByLibrary.simpleMessage("تاريخ الوفاة"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "deleteAccountExplanation": MessageLookupByLibrary.simpleMessage(
      "سيؤدي حذف حسابك إلى إزالة ملفك الشخصي وأفلامك المحفوظة وبيانات الحساب.",
    ),
    "deleteAccountQuestion": MessageLookupByLibrary.simpleMessage(
      "هل تريد حذف الحساب؟",
    ),
    "deletionDemoComplete": MessageLookupByLibrary.simpleMessage(
      "اكتملت تجربة حذف الحساب. لم يتم حذف أي حساب حقيقي أو بيانات فعلية.",
    ),
    "demoEmail": MessageLookupByLibrary.simpleMessage("alex@email.com"),
    "demoMarkVerified": MessageLookupByLibrary.simpleMessage(
      "تجربة توضيحية: تحديد البريد كمُتحقق منه",
    ),
    "demoName": MessageLookupByLibrary.simpleMessage("Alex Morgan"),
    "demoNoRealDeletion": MessageLookupByLibrary.simpleMessage(
      "للتجربة فقط · لن يتم حذف أي حساب أو بيانات فعلية.",
    ),
    "department": MessageLookupByLibrary.simpleMessage("القسم"),
    "designPreviewOnly": MessageLookupByLibrary.simpleMessage(
      "معاينة التصميم • ليست إعدادًا داخل التطبيق",
    ),
    "didNotReceiveEmail": MessageLookupByLibrary.simpleMessage(
      "لم تصلك الرسالة؟",
    ),
    "didntGetItResend": MessageLookupByLibrary.simpleMessage(
      "لم يصلك الرابط؟ يمكنك إرسال رابط جديد الآن.",
    ),
    "director": MessageLookupByLibrary.simpleMessage("المخرج"),
    "directorName": MessageLookupByLibrary.simpleMessage("لينا ريفرز"),
    "discoverRemarkableFilms": MessageLookupByLibrary.simpleMessage(
      "اكتشف أفلامًا مميزة وأعمالًا مخفية قد تصبح من مفضلاتك على الإطلاق.",
    ),
    "discoveryFilterDescription": MessageLookupByLibrary.simpleMessage(
      "ابحث عن نوع القصة التي ترغب في مشاهدتها.",
    ),
    "discoveryNeedsInternet": MessageLookupByLibrary.simpleMessage(
      "تحتاج خاصية الاستكشاف إلى اتصال بالإنترنت.",
    ),
    "editProfile": MessageLookupByLibrary.simpleMessage("تعديل الملف الشخصي"),
    "editProfileDemoHint": MessageLookupByLibrary.simpleMessage(
      "تجربة توضيحية: اضغط على اسمك لمعاينة التعديل. لن يتم حفظ أي تغييرات.",
    ),
    "emailAddress": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "emailReadOnly": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني · للقراءة فقط",
    ),
    "emailVerified": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من البريد الإلكتروني.",
    ),
    "emailVerifiedPleaseLogin": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من البريد الإلكتروني. يرجى تسجيل الدخول.",
    ),
    "emptyWatchlistDescription": MessageLookupByLibrary.simpleMessage(
      "احفظ فيلمًا في قائمة «للمشاهدة» واستعد لليلة سينمائية تستحق الانتظار.",
    ),
    "emptyWatchlistTitle": MessageLookupByLibrary.simpleMessage(
      "حكايتك القادمة تبدأ هنا.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("الإنجليزية"),
    "enterPasswordToContinue": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور للمتابعة.",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور",
    ),
    "episodeLabel": m3,
    "episodeRuntime": m4,
    "episodeShort": m5,
    "episodes": MessageLookupByLibrary.simpleMessage("الحلقات"),
    "episodesCount": m6,
    "episodesInSeason": m7,
    "expiredActionCode": MessageLookupByLibrary.simpleMessage(
      "انتهت صلاحية هذا الرابط. يرجى طلب رابط جديد.",
    ),
    "fairStrength": MessageLookupByLibrary.simpleMessage("مقبولة"),
    "favorites": MessageLookupByLibrary.simpleMessage("المفضلة"),
    "featureLabel": MessageLookupByLibrary.simpleMessage("عنوان الميزة"),
    "featuredFilm": MessageLookupByLibrary.simpleMessage("الفيلم المميز"),
    "female": MessageLookupByLibrary.simpleMessage("أنثى"),
    "filmCount": m8,
    "filmography": MessageLookupByLibrary.simpleMessage("قائمة الأعمال"),
    "filterDiscoveryDescription": MessageLookupByLibrary.simpleMessage(
      "وصف تصفية الأفلام",
    ),
    "findNextFavorite": MessageLookupByLibrary.simpleMessage(
      "اعثر على فيلمك المفضل القادم.",
    ),
    "findNextFilmKeepFavorites": MessageLookupByLibrary.simpleMessage(
      "اعثر على فيلمك القادم واحتفظ بالأفلام التي تحبها.",
    ),
    "findNextObsession": MessageLookupByLibrary.simpleMessage(
      "اكتشف شغفك السينمائي القادم.",
    ),
    "findNextOneHome": MessageLookupByLibrary.simpleMessage(
      "اعثر على حكايتك التالية في الرئيسية.",
    ),
    "findTrailersOnYoutube": MessageLookupByLibrary.simpleMessage(
      "ابحث عن الإعلانات على YouTube",
    ),
    "finishedThisStory": MessageLookupByLibrary.simpleMessage(
      "لقد أنهيت هذه الحكاية.",
    ),
    "followEmailLink": MessageLookupByLibrary.simpleMessage(
      "اتبع الرابط في بريدك الإلكتروني لاختيار كلمة مرور جديدة. تنتهي صلاحية الرابط خلال 15 دقيقة.",
    ),
    "followVerificationEmailLink": MessageLookupByLibrary.simpleMessage(
      "اتبع الرابط الموجود في بريدك الإلكتروني لتأكيد حسابك. تنتهي صلاحية الرابط خلال 15 دقيقة.",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "لا داعي للقلق. أدخل بريدك الإلكتروني وسنرسل لك رابطًا آمنًا لإعادة تعيين كلمة المرور.",
    ),
    "forgotYourPassword": MessageLookupByLibrary.simpleMessage(
      "نسيت\nكلمة المرور؟",
    ),
    "fourFilmsFourWorlds": MessageLookupByLibrary.simpleMessage(
      "أربعة أفلام. أربعة عوالم لتعيش فيها.",
    ),
    "freshStart": MessageLookupByLibrary.simpleMessage("بداية جديدة."),
    "fullName": MessageLookupByLibrary.simpleMessage("الاسم بالكامل"),
    "gender": MessageLookupByLibrary.simpleMessage("النوع"),
    "genre": MessageLookupByLibrary.simpleMessage("النوع"),
    "genreAdventure": MessageLookupByLibrary.simpleMessage("مغامرة"),
    "genreDrama": MessageLookupByLibrary.simpleMessage("دراما"),
    "glimpseOfStory": MessageLookupByLibrary.simpleMessage("لمحة من القصة"),
    "goodEvening": m9,
    "goodFilmsSaved": MessageLookupByLibrary.simpleMessage(
      "أفلام رائعة محفوظة لليلة مميزة.",
    ),
    "goodStoriesAreWaiting": MessageLookupByLibrary.simpleMessage(
      "هناك قصص رائعة في انتظارك.",
    ),
    "goodStoriesWaiting": MessageLookupByLibrary.simpleMessage(
      "هناك حكايات رائعة بانتظارك.",
    ),
    "google": MessageLookupByLibrary.simpleMessage("Google"),
    "guest": MessageLookupByLibrary.simpleMessage("ضيف"),
    "guestAccount": MessageLookupByLibrary.simpleMessage(
      "أنت تستخدم حساب ضيف.",
    ),
    "guestLosesLists": MessageLookupByLibrary.simpleMessage(
      "حساب الضيف سيفقد قوائمه.",
    ),
    "guestStars": MessageLookupByLibrary.simpleMessage("ضيوف الحلقة"),
    "highestRated": MessageLookupByLibrary.simpleMessage("الأعلى تقييمًا"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "homepage": MessageLookupByLibrary.simpleMessage("الموقع الرسمي"),
    "imdbId": MessageLookupByLibrary.simpleMessage("معرّف IMDb"),
    "invalidActionCode": MessageLookupByLibrary.simpleMessage(
      "هذا الرابط غير صالح أو تم استخدامه بالفعل.",
    ),
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "عنوان البريد الإلكتروني غير صالح.",
    ),
    "invalidResetLink": MessageLookupByLibrary.simpleMessage(
      "رابط إعادة تعيين كلمة المرور غير صالح. يرجى طلب رابط جديد.",
    ),
    "invalidTrailerLink": MessageLookupByLibrary.simpleMessage(
      "رابط الإعلان غير صالح",
    ),
    "jonahReed": MessageLookupByLibrary.simpleMessage("جونا ريد"),
    "keepMovieEasyToFind": MessageLookupByLibrary.simpleMessage(
      "اجعل العثور على فيلمك القادم أسهل.",
    ),
    "keepMyAccount": MessageLookupByLibrary.simpleMessage("الاحتفاظ بحسابي"),
    "knownFor": MessageLookupByLibrary.simpleMessage("أعمال معروفة"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("الإنجليزية"),
    "lastOrbitSynopsis": MessageLookupByLibrary.simpleMessage(
      "بعد أن تقطعت به السبل عند أطراف نظام شمسي آخذ في الخفوت، يجد رائد فضاء نفسه أمام خيار بين طريق العودة واكتشاف سيغيّر كل شيء.\n\nلكل اختيار ثمن. ومع اختبار الولاءات وتصاعد المخاطر، يتعين على الشخصيات تحديد ما هي مستعدة للتضحية به من أجل الأشخاص والأماكن التي تعتبرها موطنًا لها.\n\nحكاية تتمحور حول الشخصيات، وتتناول الشجاعة والانتماء والروابط غير المتوقعة التي تغيّر مجرى الحياة.",
    ),
    "lessScrollingMoreStories": MessageLookupByLibrary.simpleMessage(
      "تصفح أقل.\nواكتشف حكايات أكثر.",
    ),
    "library": MessageLookupByLibrary.simpleMessage("المكتبة"),
    "light": MessageLookupByLibrary.simpleMessage("فاتح"),
    "loadingDetails": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل التفاصيل…",
    ),
    "loadingMovieDetails": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل تفاصيل الفيلم…",
    ),
    "loadingMovies": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل الأفلام…",
    ),
    "loadingPersonDetails": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل تفاصيل الشخص…",
    ),
    "loadingResults": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل النتائج…",
    ),
    "loadingTvDetails": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل تفاصيل المسلسل…",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "logInAgainRetry": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول من جديد ثم حاول مرة أخرى.",
    ),
    "logInAndReturnToCinema": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول وعد إلى عالم السينما.",
    ),
    "logInWithSpacing": MessageLookupByLibrary.simpleMessage("  تسجيل الدخول"),
    "logOut": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "logOutQuestion": MessageLookupByLibrary.simpleMessage(
      "هل تريد تسجيل الخروج؟",
    ),
    "logoAttribution": MessageLookupByLibrary.simpleMessage(
      "إرشادات الشعار ونسب المصدر",
    ),
    "lookingGood": MessageLookupByLibrary.simpleMessage("يبدو رائعًا."),
    "madeForMovieLovers": MessageLookupByLibrary.simpleMessage(
      "صُنع لعشاق الأفلام.",
    ),
    "madeForMovieNights": MessageLookupByLibrary.simpleMessage(
      "صُممت لأمسيات الأفلام",
    ),
    "makeItYours": MessageLookupByLibrary.simpleMessage("اجعله يعبر عنك"),
    "male": MessageLookupByLibrary.simpleMessage("ذكر"),
    "markWatched": MessageLookupByLibrary.simpleMessage("تحديد كمُشاهَد"),
    "mediumStrength": MessageLookupByLibrary.simpleMessage("متوسطة"),
    "minimumRating": MessageLookupByLibrary.simpleMessage("أقل تقييم"),
    "miraSolis": MessageLookupByLibrary.simpleMessage("ميرا سوليس"),
    "mostPopular": MessageLookupByLibrary.simpleMessage("الأكثر شعبية"),
    "movie": MessageLookupByLibrary.simpleMessage("فيلم"),
    "movieBeyondDunes": MessageLookupByLibrary.simpleMessage("ما وراء الكثبان"),
    "movieCredits": m10,
    "movieDataProvider": MessageLookupByLibrary.simpleMessage(
      "مزود بيانات الأفلام",
    ),
    "movieLastOrbit": MessageLookupByLibrary.simpleMessage("المدار الأخير"),
    "movieLovingIdentity": MessageLookupByLibrary.simpleMessage(
      "هويتك بصفتك من عشاق الأفلام.",
    ),
    "movieNeonAfterglow": MessageLookupByLibrary.simpleMessage("توهج النيون"),
    "movieRuntime": m11,
    "movieSilentTide": MessageLookupByLibrary.simpleMessage("المد الصامت"),
    "movies": MessageLookupByLibrary.simpleMessage("أفلام"),
    "mystery": MessageLookupByLibrary.simpleMessage("غموض"),
    "neonAfterglowSynopsis": MessageLookupByLibrary.simpleMessage(
      "تقود صورة مفقودة صحفيًا يعمل في نوبة ليلية إلى عالم مدينة مضاء بالنيون، حيث لكل سر ثمن.\n\nلكل اختيار ثمن. ومع اختبار الولاءات وتصاعد المخاطر، يتعين على الشخصيات تحديد ما هي مستعدة للتضحية به من أجل الأشخاص والأماكن التي تعتبرها موطنًا لها.\n\nحكاية تتمحور حول الشخصيات، وتتناول الشجاعة والانتماء والروابط غير المتوقعة التي تغيّر مجرى الحياة.",
    ),
    "networkRequestFailed": MessageLookupByLibrary.simpleMessage(
      "خطأ في الاتصال. تحقق من اتصالك بالإنترنت.",
    ),
    "newPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "newToAppCreateAccount": MessageLookupByLibrary.simpleMessage(
      "جديد على سينما سكوب؟ أنشئ حسابًا",
    ),
    "newestRelease": MessageLookupByLibrary.simpleMessage("أحدث إصدار"),
    "nextFavoriteSeries": MessageLookupByLibrary.simpleMessage(
      "مسلسلك المفضل القادم",
    ),
    "noCastInfo": MessageLookupByLibrary.simpleMessage(
      "لا تتوفر معلومات عن طاقم التمثيل",
    ),
    "noCredits": MessageLookupByLibrary.simpleMessage("لا توجد أعمال متاحة"),
    "noEmailAppFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على تطبيق بريد إلكتروني",
    ),
    "noEmailSentDemo": MessageLookupByLibrary.simpleMessage(
      "لن يتم إرسال أي بريد إلكتروني في هذا النموذج التجريبي.",
    ),
    "noEpisodes": MessageLookupByLibrary.simpleMessage("لا توجد حلقات متاحة."),
    "noGenres": MessageLookupByLibrary.simpleMessage("لا توجد تصنيفات"),
    "noMatchDescription": MessageLookupByLibrary.simpleMessage(
      "لم نتمكن من العثور على نتيجة. جرّب عنوانًا آخر أو نوعًا مختلفًا، أو امسح عوامل التصفية.",
    ),
    "noMatchHeadline": MessageLookupByLibrary.simpleMessage(
      "لا توجد مفاجآت في الحبكة هنا.",
    ),
    "noMatchTitle": MessageLookupByLibrary.simpleMessage("فيلم من عالم آخر"),
    "noOverview": MessageLookupByLibrary.simpleMessage("لا يوجد ملخص."),
    "noProductionInfo": MessageLookupByLibrary.simpleMessage(
      "لا تتوفر معلومات عن الإنتاج",
    ),
    "noResultsFound": MessageLookupByLibrary.simpleMessage("لا توجد نتائج"),
    "noSeasons": MessageLookupByLibrary.simpleMessage("لا توجد مواسم"),
    "noSimilarMovies": MessageLookupByLibrary.simpleMessage(
      "لا توجد أفلام مشابهة",
    ),
    "noSimilarTvShows": MessageLookupByLibrary.simpleMessage(
      "لا توجد مسلسلات مشابهة",
    ),
    "noTrailerAvailable": MessageLookupByLibrary.simpleMessage(
      "لا يتوفر إعلان",
    ),
    "noTrailerForMovie": MessageLookupByLibrary.simpleMessage(
      "لا يتوفر إعلان لهذا الفيلم حتى الآن.",
    ),
    "noTrailerForTvShow": MessageLookupByLibrary.simpleMessage(
      "لا يتوفر إعلان لهذا المسلسل",
    ),
    "noVideoAttached": MessageLookupByLibrary.simpleMessage(
      "لا يوجد فيديو مرفق. تظهر عناصر التحكم لأغراض التصميم فقط.",
    ),
    "nonBinary": MessageLookupByLibrary.simpleMessage("غير ثنائي"),
    "notSpecified": MessageLookupByLibrary.simpleMessage("غير محدد"),
    "notVerifiedYet": MessageLookupByLibrary.simpleMessage(
      "لم يتم التحقق بعد. افتح رابط البريد الإلكتروني ثم حاول مرة أخرى.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage(
      "لا يوجد شيء هنا بعد",
    ),
    "numberAndSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "رقم ورمز خاص",
    ),
    "offline": MessageLookupByLibrary.simpleMessage("أنت غير متصل بالإنترنت"),
    "onTheAir": MessageLookupByLibrary.simpleMessage("يُعرض حاليًا"),
    "openEmail": MessageLookupByLibrary.simpleMessage("فتح البريد الإلكتروني"),
    "openEmailLink": MessageLookupByLibrary.simpleMessage(
      "افتح الرابط في بريدك الوارد، ثم عُد إلى هنا.",
    ),
    "orContinueWith": MessageLookupByLibrary.simpleMessage(
      "أو المتابعة باستخدام",
    ),
    "pageNumber": m12,
    "pageOfTotal": m13,
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordChangedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم تغيير كلمة المرور بنجاح.",
    ),
    "passwordRequirements": MessageLookupByLibrary.simpleMessage(
      "استخدم 8 أحرف على الأقل، ورقمًا ورمزًا خاصًا.",
    ),
    "passwordResendCountdown": m14,
    "passwordUpdated": MessageLookupByLibrary.simpleMessage(
      "تم تحديث كلمة المرور.",
    ),
    "passwordUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث كلمة المرور بنجاح. سجّل الدخول واستمتع مجددًا بأفضل الأفلام.",
    ),
    "personDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الشخص"),
    "personMovieCreditCount": m15,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "المعلومات الشخصية",
    ),
    "personalizedDiscoveryHeadline": MessageLookupByLibrary.simpleMessage(
      "عنوان الاستكشاف المخصص",
    ),
    "placeOfBirth": MessageLookupByLibrary.simpleMessage("مكان الميلاد"),
    "pleaseTryAgain": MessageLookupByLibrary.simpleMessage(
      "يرجى المحاولة مرة أخرى.",
    ),
    "plotTwist": MessageLookupByLibrary.simpleMessage("مفاجأة غير متوقعة"),
    "popularRightNow": MessageLookupByLibrary.simpleMessage(
      "الأكثر رواجًا الآن",
    ),
    "popularity": MessageLookupByLibrary.simpleMessage("الشعبية"),
    "previewLoadingStates": MessageLookupByLibrary.simpleMessage(
      "معاينة حالات تحميل الأفلام والاتصال: التحميل والخطأ وانقطاع الاتصال.",
    ),
    "privacyNotice": MessageLookupByLibrary.simpleMessage("إشعار الخصوصية"),
    "privacySecurity": MessageLookupByLibrary.simpleMessage("الخصوصية والأمان"),
    "production": MessageLookupByLibrary.simpleMessage("الإنتاج"),
    "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "profileChangesSaved": MessageLookupByLibrary.simpleMessage(
      "تم حفظ تغييرات ملفك الشخصي في هذا النموذج التجريبي.",
    ),
    "profileInformation": MessageLookupByLibrary.simpleMessage(
      "معلومات الملف الشخصي",
    ),
    "prototypeDataDisclosure": MessageLookupByLibrary.simpleMessage(
      "إفصاح بيانات النموذج التجريبي",
    ),
    "prototypeDemo": MessageLookupByLibrary.simpleMessage("نموذج تجريبي"),
    "prototypeDemoConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد النموذج التجريبي",
    ),
    "prototypeNotLive": MessageLookupByLibrary.simpleMessage(
      "هذا نموذج أولي للمنتج وليس خدمة فعلية.",
    ),
    "prototypePrivacySecurity": MessageLookupByLibrary.simpleMessage(
      "نسخة تجريبية · مراجعة الخصوصية والأمان",
    ),
    "ratingCount": m16,
    "ratingMinimum": m17,
    "ratingOutOfTen": m18,
    "readFullSynopsis": MessageLookupByLibrary.simpleMessage(
      "قراءة ملخص القصة كاملًا",
    ),
    "readMore": MessageLookupByLibrary.simpleMessage("قراءة المزيد"),
    "recentlyAdded": MessageLookupByLibrary.simpleMessage("أُضيفت مؤخرًا"),
    "refineYourScene": MessageLookupByLibrary.simpleMessage(
      "حدد ما يناسب مزاجك",
    ),
    "releaseDateUnknown": MessageLookupByLibrary.simpleMessage(
      "تاريخ العرض غير معروف",
    ),
    "releaseYear": MessageLookupByLibrary.simpleMessage("سنة الإصدار"),
    "releaseYearGenre": m19,
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "تذكرت كلمة المرور؟ تسجيل الدخول",
    ),
    "rememberYourPasswordLogin": MessageLookupByLibrary.simpleMessage(
      "تذكرت كلمة المرور؟ تسجيل الدخول",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("إزالة"),
    "removedFromToWatch": MessageLookupByLibrary.simpleMessage(
      "تمت الإزالة من قائمة «للمشاهدة»",
    ),
    "resendAvailableIn": m20,
    "resendEmail": MessageLookupByLibrary.simpleMessage("إعادة إرسال البريد"),
    "resetAll": MessageLookupByLibrary.simpleMessage("إعادة ضبط الكل"),
    "resetEmailSent": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رسالة إعادة تعيين كلمة المرور.",
    ),
    "resetLinkSentTo": MessageLookupByLibrary.simpleMessage(
      "أرسلنا رابط إعادة تعيين كلمة المرور إلى",
    ),
    "resetPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "لا تقلق. أدخل بريدك الإلكتروني وسنرسل إليك رابطًا آمنًا لإعادة تعيين كلمة المرور.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "reviewAccountDeletion": MessageLookupByLibrary.simpleMessage(
      "مراجعة حذف الحساب",
    ),
    "reviewDeletion": MessageLookupByLibrary.simpleMessage(
      "راجع ما سيتم حذفه قبل التأكيد",
    ),
    "runtimeMinutes": m21,
    "save": MessageLookupByLibrary.simpleMessage("حفظ"),
    "saveFilmsForLater": MessageLookupByLibrary.simpleMessage(
      "احفظ الأفلام التي تلفت انتباهك، واجعل كل ليلة سينمائية مميزة.",
    ),
    "saved": MessageLookupByLibrary.simpleMessage("تم الحفظ"),
    "savedItem": MessageLookupByLibrary.simpleMessage("محفوظ"),
    "savedMoviesUnchanged": MessageLookupByLibrary.simpleMessage(
      "لم تتغير أفلامك المحفوظة.",
    ),
    "sciFi": MessageLookupByLibrary.simpleMessage("خيال علمي"),
    "search": MessageLookupByLibrary.simpleMessage("بحث"),
    "seasonLabel": m22,
    "seasons": MessageLookupByLibrary.simpleMessage("المواسم"),
    "seasonsCount": m23,
    "secureAccountEndlessStories": MessageLookupByLibrary.simpleMessage(
      "حساب آمن. حكايات بلا حدود.",
    ),
    "seeAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "sendResetLink": MessageLookupByLibrary.simpleMessage(
      "إرسال رابط إعادة التعيين",
    ),
    "showLess": MessageLookupByLibrary.simpleMessage("عرض أقل"),
    "silentTideSynopsis": MessageLookupByLibrary.simpleMessage(
      "عندما يختفي حارس منارة قبل عاصفة عنيفة، تعود ابنته إلى الساحل لتكشف الأسرار التي أخفتها الجزيرة.\n\nلكل اختيار ثمن. ومع اختبار الولاءات وتصاعد المخاطر، يتعين على الشخصيات تحديد ما هي مستعدة للتضحية به من أجل الأشخاص والأماكن التي تعتبرها موطنًا لها.\n\nحكاية تتمحور حول الشخصيات، وتتناول الشجاعة والانتماء والروابط غير المتوقعة التي تغيّر مجرى الحياة.",
    ),
    "similarMovies": MessageLookupByLibrary.simpleMessage("أفلام مشابهة"),
    "similarTvShows": MessageLookupByLibrary.simpleMessage("مسلسلات مشابهة"),
    "simulatedValidation": MessageLookupByLibrary.simpleMessage(
      "تجربة توضيحية: اضغط على الحقل لإدخال كلمة مرور صحيحة بشكل تجريبي.",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير متوقع.",
    ),
    "sortBy": MessageLookupByLibrary.simpleMessage("ترتيب حسب"),
    "sortYourLibrary": MessageLookupByLibrary.simpleMessage("ترتيب مكتبتك"),
    "startYourStory": MessageLookupByLibrary.simpleMessage("ابدأ حكايتك."),
    "strongPassword": MessageLookupByLibrary.simpleMessage("كلمة مرور قوية"),
    "strongStrength": MessageLookupByLibrary.simpleMessage("قوية"),
    "supportingCast": MessageLookupByLibrary.simpleMessage("ممثل مساعد"),
    "swipeHint": MessageLookupByLibrary.simpleMessage("اسحب للإزالة"),
    "swipeToRemoveHint": MessageLookupByLibrary.simpleMessage(
      "اسحب الفيلم إلى اليمين لإزالته.",
    ),
    "system": MessageLookupByLibrary.simpleMessage("حسب الجهاز"),
    "theFullStory": MessageLookupByLibrary.simpleMessage("القصة كاملة"),
    "theStory": MessageLookupByLibrary.simpleMessage("القصة"),
    "thriller": MessageLookupByLibrary.simpleMessage("إثارة"),
    "titleAZ": MessageLookupByLibrary.simpleMessage("العنوان من أ إلى ي"),
    "titlesCount": m24,
    "tmdbDisclaimer": MessageLookupByLibrary.simpleMessage(
      "يستخدم هذا المنتج واجهة TMDB API، لكنه غير معتمد أو مدعوم من TMDB.",
    ),
    "toWatch": MessageLookupByLibrary.simpleMessage("للمشاهدة"),
    "tonightsPicks": MessageLookupByLibrary.simpleMessage("اختيارات الليلة"),
    "tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "عدد المحاولات كبير جدًا. يرجى المحاولة لاحقًا.",
    ),
    "topRated": MessageLookupByLibrary.simpleMessage("الأعلى تقييمًا"),
    "totalRuntime": MessageLookupByLibrary.simpleMessage("المدة الإجمالية"),
    "trailer": MessageLookupByLibrary.simpleMessage("الإعلان"),
    "trailerAvailabilityNote": MessageLookupByLibrary.simpleMessage(
      "يعتمد توفر الإعلان على مصدر بيانات الفيلم.",
    ),
    "trendingToday": m25,
    "tryAgain": MessageLookupByLibrary.simpleMessage("حاول مرة أخرى"),
    "tvSeries": MessageLookupByLibrary.simpleMessage("مسلسل"),
    "tvShow": MessageLookupByLibrary.simpleMessage("مسلسل"),
    "tvShows": MessageLookupByLibrary.simpleMessage("مسلسلات"),
    "undo": MessageLookupByLibrary.simpleMessage("تراجع"),
    "unknown": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "unknownDepartment": MessageLookupByLibrary.simpleMessage("قسم غير معروف"),
    "unknownDuration": MessageLookupByLibrary.simpleMessage("المدة غير معروفة"),
    "unknownStatus": MessageLookupByLibrary.simpleMessage("الحالة غير معروفة"),
    "updatePassword": MessageLookupByLibrary.simpleMessage("تحديث كلمة المرور"),
    "userNotFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على حساب بهذا البريد الإلكتروني.",
    ),
    "verificationEmailSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رسالة التحقق بنجاح.",
    ),
    "verificationFailed": MessageLookupByLibrary.simpleMessage(
      "فشل التحقق. يرجى المحاولة مرة أخرى.",
    ),
    "verificationLinkExpired": MessageLookupByLibrary.simpleMessage(
      "هذا الرابط غير صالح أو انتهت صلاحيته. يرجى طلب رابط جديد.",
    ),
    "verificationLinkSentTo": MessageLookupByLibrary.simpleMessage(
      "أرسلنا رابط التحقق إلى",
    ),
    "verificationSimulated": MessageLookupByLibrary.simpleMessage(
      "تجربة توضيحية: عملية التحقق محاكاة في هذا النموذج.",
    ),
    "verifyYourEmail": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الإلكتروني.",
    ),
    "viewDemoProfile": MessageLookupByLibrary.simpleMessage(
      "اعرض اسمك وبريدك الإلكتروني التجريبيين أو جرّب تعديلهما.",
    ),
    "viewDetails": MessageLookupByLibrary.simpleMessage("عرض التفاصيل"),
    "viewFilm": MessageLookupByLibrary.simpleMessage("عرض الفيلم"),
    "viewShow": MessageLookupByLibrary.simpleMessage("عرض المسلسل"),
    "visitTmdb": MessageLookupByLibrary.simpleMessage(
      "زيارة قاعدة بيانات الأفلام",
    ),
    "watchTrailer": MessageLookupByLibrary.simpleMessage("شاهد الإعلان"),
    "watched": MessageLookupByLibrary.simpleMessage("تمت مشاهدته"),
    "watchedRecently": MessageLookupByLibrary.simpleMessage("شوهدت مؤخرًا"),
    "weakPassword": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور ضعيفة جدًا. يرجى اختيار كلمة مرور أقوى.",
    ),
    "weakStrength": MessageLookupByLibrary.simpleMessage("ضعيفة"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("مرحبًا بعودتك."),
    "welcomeUser": m26,
    "whatsYourScene": MessageLookupByLibrary.simpleMessage(
      "ما الذي يناسب مزاجك الليلة؟",
    ),
    "worldOfStories": MessageLookupByLibrary.simpleMessage("عالم من الحكايات"),
    "youAreAllSet": MessageLookupByLibrary.simpleMessage("أنت جاهز الآن."),
    "youCanStillExplore": MessageLookupByLibrary.simpleMessage(
      "لا يزال بإمكانك استكشاف تفاصيل الفيلم.",
    ),
    "yourAccountYourChoices": MessageLookupByLibrary.simpleMessage(
      "حسابك، واختياراتك",
    ),
    "yourLibrary": MessageLookupByLibrary.simpleMessage("مكتبتك"),
    "yourNextChapter": MessageLookupByLibrary.simpleMessage(
      "فصلك السينمائي القادم يبدأ هنا",
    ),
    "yourSpace": MessageLookupByLibrary.simpleMessage("مساحتك"),
    "yourTasteYourWatchlist": MessageLookupByLibrary.simpleMessage(
      "ذوقك.\nوقائمتك للمشاهدة.",
    ),
    "yourWatchlist": MessageLookupByLibrary.simpleMessage("قائمة مشاهداتك"),
    "youreAllSet": MessageLookupByLibrary.simpleMessage("أصبحت جاهزًا!"),
  };
}
