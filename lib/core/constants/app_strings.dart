/// Central source of user-facing copy. Keep screen text out of widget files.
abstract final class AppStrings {
  AppStrings._();

  // App branding.
  static const appName = 'Urdu Qaida';
  static const heroTagline = 'Learn • Practice • Play';
  static const splashTagline = 'Learn Urdu Alphabet\nin a Fun Way!';
  static const continueLearning = 'Continue Learning';

  // Bottom navigation.
  static const navHome = 'Home';
  static const navLearn = 'Learn';
  static const navGames = 'Games';
  static const navProgress = 'Progress';

  // Home screen.
  static const greeting = 'Hello, Learner! 👋';
  static const greetingSubtitle = 'Ready for a little learning?';
  static const chooseLearningPath = 'Choose your learning path';
  static const letsLearn = 'Let’s Learn!';
  static const funActivities = 'Fun Activities';
  static const practiceThroughPlay = 'Practice through play';
  static const listenPronounceActivity = 'Listen & Pronounce';
  static const listenPronounceHint = 'Tap a letter or word to hear it';
  static const writingPractice = 'Writing Practice';
  static const writingPracticeHint = 'Trace letters with your finger';
  static const learningGames = 'Learning Games & Quiz';
  static const learningGamesHint = 'Match, arrange and test your skills';
  static const myProgress = 'My Progress';
  static const viewAll = 'View all';
  static const lettersLearned = 'Letters learned  •  12 / 39';

  // Learning categories.
  static const huroof = 'حروف';
  static const harakat = 'حرکات';
  static const jorTor = 'جوڑ توڑ';
  static const alfaaz = 'الفاظ';
  static const learningCategories = [huroof, harakat, jorTor, alfaaz];

  // Onboarding.
  static const learnLetters = 'Learn Letters';
  static const listenPronounce = 'Listen & Pronounce';
  static const playPractice = 'Play & Practice';
  static const learnLettersUrdu = 'حروف سیکھیں';
  static const listenPronounceUrdu = 'سنیں اور بولیں';
  static const playPracticeUrdu = 'کھیلیں اور مشق کریں';
  static const learnLettersDescription =
      'Discover Urdu letters with colorful pictures and fun lessons.';
  static const listenPronounceDescription =
      'Listen to every letter and learn how to pronounce it.';
  static const playPracticeDescription =
      'Practice what you learn with fun activities and games.';
  static const skip = 'Skip';
  static const next = 'Next';
  static const getStarted = 'Get Started';

  // Pronunciation and learning actions.
  static const listen = 'Listen';
  static const startLesson = 'Start lesson';
  static const urduVoiceUnavailable =
      'Urdu voice is not available on this device. Install an Urdu voice in your text-to-speech settings.';
  static const speechPlaybackFailed =
      'Could not play pronunciation. Please check your device speech settings.';
  static const writingPracticeComingSoon =
      'Writing Practice screen is planned as the next learning flow.';

  // Lesson titles and descriptions.
  static const alif = 'Alif';
  static const bay = 'Bay';
  static const pay = 'Pay';
  static const tay = 'Tay';
  static const recognizeAlif = 'Recognize Alif and learn its sound';
  static const practiceBay = 'Listen and practice Bay';
  static const recognizePay = 'Recognize and pronounce Pay';
  static const exploreTay = 'Explore the letter Tay';
  static const zabar = 'Zabar';
  static const zer = 'Zer';
  static const pesh = 'Pesh';
  static const shortASound = 'Learn the short “a” sound';
  static const shortISound = 'Learn the short “i” sound';
  static const shortUSound = 'Learn the short “u” sound';
  static const joinLetters = 'Join letters';
  static const buildAWord = 'Build a word';
  static const blendLetters = 'Blend two letters together';
  static const readJoinedWord = 'Read a word by joining sounds';
  static const anaar = 'Anaar';
  static const aam = 'Aam';
  static const kitaab = 'Kitaab';
  static const readWithPicture = 'Read the word with its picture';
  static const listenReadRepeat = 'Listen, read and repeat';
  static const breakWordIntoLetters = 'Break a word into letters';

  // Urdu learning text.
  static const alifUrdu = 'ا';
  static const bayUrdu = 'ب';
  static const payUrdu = 'پ';
  static const tayUrdu = 'ت';
  static const zabarUrdu = 'َ';
  static const zerUrdu = 'ِ';
  static const peshUrdu = 'ُ';
  static const joinedLettersUrdu = 'اب';
  static const joinedWordUrdu = 'بابا';
  static const anaarUrdu = 'انار';
  static const aamUrdu = 'آم';
  static const kitaabUrdu = 'کتاب';
}
