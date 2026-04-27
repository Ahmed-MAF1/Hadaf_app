import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Best deeds are those done consistently'**
  String get tagline;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Hadaf'**
  String get appName;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Hadaf'**
  String get welcome;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **'Number of times the khatma'**
  String get times;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @assalamuAlaikum.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum,'**
  String get assalamuAlaikum;

  /// No description provided for @quranCompletion.
  ///
  /// In en, this message translates to:
  /// **'Quran Completion & Islamic Productivity'**
  String get quranCompletion;

  /// No description provided for @khatmaProgress.
  ///
  /// In en, this message translates to:
  /// **'Khatma Progress'**
  String get khatmaProgress;

  /// No description provided for @pagesRead.
  ///
  /// In en, this message translates to:
  /// **'Pages Read'**
  String get pagesRead;

  /// No description provided for @pagesLeft.
  ///
  /// In en, this message translates to:
  /// **'Pages Left'**
  String get pagesLeft;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoal;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get from;

  /// No description provided for @dailyAzkar.
  ///
  /// In en, this message translates to:
  /// **'Daily Azkar'**
  String get dailyAzkar;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @tasbeeh.
  ///
  /// In en, this message translates to:
  /// **'Tasbeeh'**
  String get tasbeeh;

  /// No description provided for @planner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get planner;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// No description provided for @readFromMushaf.
  ///
  /// In en, this message translates to:
  /// **'Read from Mus\'haf'**
  String get readFromMushaf;

  /// No description provided for @readFromApp.
  ///
  /// In en, this message translates to:
  /// **'Read from App'**
  String get readFromApp;

  /// No description provided for @sadaqahReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily Sadaqah Reminder'**
  String get sadaqahReminder;

  /// No description provided for @sadaqahIdea1.
  ///
  /// In en, this message translates to:
  /// **'Smile at your brother/sister'**
  String get sadaqahIdea1;

  /// No description provided for @sadaqahIdea2.
  ///
  /// In en, this message translates to:
  /// **'Give water to someone thirsty'**
  String get sadaqahIdea2;

  /// No description provided for @sadaqahIdea3.
  ///
  /// In en, this message translates to:
  /// **'Help someone with their groceries'**
  String get sadaqahIdea3;

  /// No description provided for @sadaqahIdea4.
  ///
  /// In en, this message translates to:
  /// **'Make dua for someone in need'**
  String get sadaqahIdea4;

  /// No description provided for @sadaqahIdea5.
  ///
  /// In en, this message translates to:
  /// **'Share beneficial knowledge'**
  String get sadaqahIdea5;

  /// No description provided for @sadaqahIdea6.
  ///
  /// In en, this message translates to:
  /// **'Remove something harmful from the road'**
  String get sadaqahIdea6;

  /// No description provided for @sadaqahIdea7.
  ///
  /// In en, this message translates to:
  /// **'Visit a sick person'**
  String get sadaqahIdea7;

  /// No description provided for @sadaqahIdea8.
  ///
  /// In en, this message translates to:
  /// **'Feed a fasting person'**
  String get sadaqahIdea8;

  /// No description provided for @sadaqahIdea9.
  ///
  /// In en, this message translates to:
  /// **'Give charity, even if small'**
  String get sadaqahIdea9;

  /// No description provided for @sadaqahIdea10.
  ///
  /// In en, this message translates to:
  /// **'Pray for your parents'**
  String get sadaqahIdea10;

  /// No description provided for @sadaqahIdea11.
  ///
  /// In en, this message translates to:
  /// **'Teach someone Quran'**
  String get sadaqahIdea11;

  /// No description provided for @sadaqahIdea12.
  ///
  /// In en, this message translates to:
  /// **'Forgive someone who wronged you'**
  String get sadaqahIdea12;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @mashaAllah.
  ///
  /// In en, this message translates to:
  /// **'Masha\'Allah!'**
  String get mashaAllah;

  /// No description provided for @khatmaCompleted.
  ///
  /// In en, this message translates to:
  /// **'You have completed a Khatma! May Allah accept your efforts.'**
  String get khatmaCompleted;

  /// No description provided for @startNewKhatma.
  ///
  /// In en, this message translates to:
  /// **'Start New Khatma'**
  String get startNewKhatma;

  /// No description provided for @planYourKhatma.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Khatma'**
  String get planYourKhatma;

  /// No description provided for @setGoals.
  ///
  /// In en, this message translates to:
  /// **'Set your goals and track your progress'**
  String get setGoals;

  /// No description provided for @totalPages.
  ///
  /// In en, this message translates to:
  /// **'Total Pages'**
  String get totalPages;

  /// No description provided for @yourProgress.
  ///
  /// In en, this message translates to:
  /// **'Your Progress'**
  String get yourProgress;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'You completed'**
  String get completed;

  /// No description provided for @yourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your Plan'**
  String get yourPlan;

  /// No description provided for @targetKhatmas.
  ///
  /// In en, this message translates to:
  /// **'Target Khatmas'**
  String get targetKhatmas;

  /// No description provided for @targetKhatmasHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 4 (for Ramadan)'**
  String get targetKhatmasHint;

  /// No description provided for @daysToComplete.
  ///
  /// In en, this message translates to:
  /// **'Days to Complete'**
  String get daysToComplete;

  /// No description provided for @daysToCompleteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 30 (days)'**
  String get daysToCompleteHint;

  /// No description provided for @currentPage.
  ///
  /// In en, this message translates to:
  /// **'Current Page'**
  String get currentPage;

  /// No description provided for @currentPageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 1'**
  String get currentPageHint;

  /// No description provided for @calculateMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Calculate My Plan'**
  String get calculateMyPlan;

  /// No description provided for @yourReadingPlan.
  ///
  /// In en, this message translates to:
  /// **'Your Reading Plan'**
  String get yourReadingPlan;

  /// No description provided for @pagesPerDay.
  ///
  /// In en, this message translates to:
  /// **'Pages Per Day'**
  String get pagesPerDay;

  /// No description provided for @pagesDaily.
  ///
  /// In en, this message translates to:
  /// **'pages daily'**
  String get pagesDaily;

  /// No description provided for @completion.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get completion;

  /// No description provided for @tipsForSuccess.
  ///
  /// In en, this message translates to:
  /// **'Tips for Success'**
  String get tipsForSuccess;

  /// No description provided for @tip1.
  ///
  /// In en, this message translates to:
  /// **'Read at the same time every day'**
  String get tip1;

  /// No description provided for @tip2.
  ///
  /// In en, this message translates to:
  /// **'Start with Bismillah and proper intention'**
  String get tip2;

  /// No description provided for @tip3.
  ///
  /// In en, this message translates to:
  /// **'Understand what you read (Tafsir)'**
  String get tip3;

  /// No description provided for @tip4.
  ///
  /// In en, this message translates to:
  /// **'Don\'t rush - quality over quantity'**
  String get tip4;

  /// No description provided for @tip5.
  ///
  /// In en, this message translates to:
  /// **'Make dua after completing your daily goal'**
  String get tip5;

  /// No description provided for @digitalTasbeeh.
  ///
  /// In en, this message translates to:
  /// **'Digital Tasbeeh'**
  String get digitalTasbeeh;

  /// No description provided for @tapHere.
  ///
  /// In en, this message translates to:
  /// **'TAP HERE'**
  String get tapHere;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetCounter.
  ///
  /// In en, this message translates to:
  /// **'Reset Counter'**
  String get resetCounter;

  /// No description provided for @resetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset the counter?'**
  String get resetConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @tasbeehCompleted.
  ///
  /// In en, this message translates to:
  /// **'You completed {count} {name}'**
  String tasbeehCompleted(Object count, Object name);

  /// No description provided for @startAgain.
  ///
  /// In en, this message translates to:
  /// **'Start Again'**
  String get startAgain;

  /// No description provided for @videoHub.
  ///
  /// In en, this message translates to:
  /// **'Video Hub'**
  String get videoHub;

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @sadaqahReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder to do good deeds'**
  String get sadaqahReminderSubtitle;

  /// No description provided for @dailyNotifications.
  ///
  /// In en, this message translates to:
  /// **'Daily Notifications'**
  String get dailyNotifications;

  /// No description provided for @dailyNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders for your daily Quran reading'**
  String get dailyNotificationsSubtitle;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use dark theme throughout the app'**
  String get darkModeSubtitle;

  /// No description provided for @quran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quran;

  /// No description provided for @khatmaCount.
  ///
  /// In en, this message translates to:
  /// **'Khatma Count'**
  String get khatmaCount;

  /// No description provided for @khatmaCountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} completed'**
  String khatmaCountSubtitle(Object count);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutHadaf.
  ///
  /// In en, this message translates to:
  /// **'About Hadaf'**
  String get aboutHadaf;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Give us your feedback'**
  String get rateAppSubtitle;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @shareAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share with friends and family'**
  String get shareAppSubtitle;

  /// No description provided for @resetAllData.
  ///
  /// In en, this message translates to:
  /// **'Reset All Data'**
  String get resetAllData;

  /// No description provided for @resetAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all progress and settings'**
  String get resetAllDataSubtitle;

  /// No description provided for @resetAllDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will reset all your progress including khatma count, current page, and tasbeeh counters. This action cannot be undone.'**
  String get resetAllDataConfirm;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change app language'**
  String get languageSubtitle;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @updateCurrentPage.
  ///
  /// In en, this message translates to:
  /// **'Update Current Page'**
  String get updateCurrentPage;

  /// No description provided for @pageNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Page Number (1-604)'**
  String get pageNumberHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @madeWithLove.
  ///
  /// In en, this message translates to:
  /// **'Made with love for the Ummah'**
  String get madeWithLove;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @prayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayer;

  /// No description provided for @sleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get sleep;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @tafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsir;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @stories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get stories;

  /// No description provided for @seerah.
  ///
  /// In en, this message translates to:
  /// **'Seerah'**
  String get seerah;

  /// No description provided for @fiqh.
  ///
  /// In en, this message translates to:
  /// **'Fiqh'**
  String get fiqh;

  /// No description provided for @views.
  ///
  /// In en, this message translates to:
  /// **'views'**
  String get views;

  /// No description provided for @likes.
  ///
  /// In en, this message translates to:
  /// **'likes'**
  String get likes;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @subhanAllah.
  ///
  /// In en, this message translates to:
  /// **'Subhan Allah'**
  String get subhanAllah;

  /// No description provided for @alhamdulillah.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get alhamdulillah;

  /// No description provided for @allahuAkbar.
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get allahuAkbar;

  /// No description provided for @laIlahaIllallah.
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get laIlahaIllallah;

  /// No description provided for @mayAllahAccept.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept your sadaqah!'**
  String get mayAllahAccept;

  /// No description provided for @hadithSadaqah.
  ///
  /// In en, this message translates to:
  /// **'The believer\'s shade on the Day of Resurrection will be his charity.'**
  String get hadithSadaqah;

  /// No description provided for @hadithSadaqahSource.
  ///
  /// In en, this message translates to:
  /// **'- Prophet Muhammad (PBUH) [Tirmidhi]'**
  String get hadithSadaqahSource;

  /// No description provided for @hadithTasbeeh.
  ///
  /// In en, this message translates to:
  /// **'Whoever glorifies Allah 100 times, 1000 good deeds are written for him'**
  String get hadithTasbeeh;

  /// No description provided for @quranVerse.
  ///
  /// In en, this message translates to:
  /// **'Indeed, Allah will not change the condition of a people until they change what is in themselves.'**
  String get quranVerse;

  /// No description provided for @tap.
  ///
  /// In en, this message translates to:
  /// **'TAP HERE'**
  String get tap;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
