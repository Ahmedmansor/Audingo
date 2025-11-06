//       what the difference between "https://drive.google.com/file/d/1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4"
// // and the url you brovided "https://drive.google.com/uc?export=download&id=1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4"
// // this is the full url "https://drive.google.com/file/d/1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4/view?usp=drive_link"
// // please difine the difference in datail please ?

class EducationItemModel {
  final String title;
  final String image;
  final List<Map> words;
  final List<String> answers;
  final List<String> questions;
  final String? videoId;
  final Map? level;
  final String? subtitleFile;
  final String? songUrl;

  EducationItemModel(
      {required this.title,
      required this.image,
      required this.words,
      required this.answers,
      required this.questions,
      required this.videoId,
      required this.level,
      required this.subtitleFile,
      required this.songUrl});
}

// List<EducationItemModel> englishSongs = [
//   EducationItemModel(
//     subtitleFile: 'assets/srts/Heartstrings and Goodbyes.json',

//     songUrl:
//         'https://drive.google.com/uc?export=download&id=1j0lQ6uNZU_8OCBNly7dAccoanuXf-AQ4',

//     level: {
//       'A1': '5%',
//       'A2': '10%',
//       'B1': '20%',
//       'B2': '30%',
//       'C1': '25%',
//       'C2': '10%',
//     },
//     title: 'Heartstrings and Goodbyes',
//     image: 'assets/images/Heartstrings and Goodbyes.jpg',
//     words: [
//       {
//         "Arabic": "لقد فعلت ذلك عمدا",
//         "english": "You did it on purpose",
//         "Example":
//             "If I didn't know better, I would say you did it on purpose.\n \nإذا لم أكن علي دراية، فسأقول إنك فعلت ذلك عن قصد"
//       },
//       {
//         "Arabic": "عواقب",
//         "english": "consequences",
//       },
//       {"Arabic": "حقيقية", "english": "Bona fide"},
//       {"Arabic": "تلعثم", "english": "Slurring"},
//       {"Arabic": "مشهور بسوء السمعة", "english": "notorious"},
//       {"Arabic": "اصبع السبابة", "english": "index finger"},
//       {"Arabic": "يهدئ", "english": "pacifies"},
//       {"Arabic": "امعاء", "english": "intestine"},
//       {"Arabic": "بكل صراحه", "english": "In all fairness"},
//       {"Arabic": "خوض و تعمق", "english": "Delving"},
//       {"Arabic": "مجنون", "english": "lunatic"},
//       {"Arabic": "بسخرية - باستهزاء", "english": "sarcastically"},
//       {"Arabic": "عدواني - محارب", "english": "Belligerent"},
//       {"Arabic": "قبيحة", "english": "unsightly"},
//       {"Arabic": "خشنة - علقة", "english": "snagged"},
//       {"Arabic": "خطر تهديد", "english": "Threat"},
//       {"Arabic": "بشدة - بقوة", "english": "Fiercely"},
//       {"Arabic": "فائض", "english": "Surplus"},
//       {"Arabic": "تراكم - تجمع", "english": "Accumulated"}
//     ],
//     questions: [
//       "لقد فعلت ذلك عمدا",
//       "عواقب",
//       "حقيقية",
//       "تلعثم",
//       "مشهور بسوء السمعة",
//       "اصبع السبابة",
//       "يهدئ",
//       "امعاء",
//       "بكل صراحه",
//       "خوض و تعمق",
//       "مجنون",
//       "بسخرية - باستهزاء",
//       "عدواني - محارب",
//       "قبيحة",
//       "خشنة - علقة",
//       "خطر تهديد",
//       "بشدة - بقوة",
//       "فائض",
//       "تراكم - تجمع"
//     ],
//     answers: [
//       "You did it on purpose",
//       "consequences",
//       "Bona fide",
//       "Slurring",
//       "notorious",
//       "index finger",
//       "pacifies",
//       "intestine",
//       "In all fairness",
//       "Delving",
//       "lunatic",
//       "sarcastically",
//       "Belligerent",
//       "unsightly",
//       "snagged",
//       "Threat",
//       "Fiercely",
//       "Surplus",
//       "Accumulated"
//     ],
//     videoId: 'null',
//   ),
// ];
