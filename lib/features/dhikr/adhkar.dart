/// Tek bir zikir: Arapça metin, Türkçe okunuş, anlam ve tekrar sayısı.
class Dhikr {
  const Dhikr({
    required this.id,
    required this.title,
    required this.arabic,
    required this.reading,
    required this.meaning,
    required this.count,
    this.source,
  });

  final String id;
  final String title;
  final String arabic;
  final String reading;
  final String meaning;
  final int count;
  final String? source;
}

const _ayetelKursi = Dhikr(
  id: 'ayetel_kursi',
  title: 'Âyetü\'l-Kürsî',
  arabic: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ '
      'لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ '
      'يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ '
      'وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ',
  reading: 'Allâhü lâ ilâhe illâ hüve\'l-hayyü\'l-kayyûm. Lâ te\'huzühû sinetün ve lâ nevm. '
      'Lehû mâ fi\'s-semâvâti ve mâ fi\'l-ard. Men zellezî yeşfeu indehû illâ bi-iznih. '
      'Ya\'lemü mâ beyne eydîhim ve mâ halfehüm. Ve lâ yühîtûne bi-şey\'in min ilmihî illâ bi-mâ şâe. '
      'Vesia kürsiyyühü\'s-semâvâti ve\'l-ard. Ve lâ yeûdühû hıfzuhumâ ve hüve\'l-aliyyü\'l-azîm.',
  meaning: 'Allah, kendisinden başka ilah olmayandır; diridir, her şeyi ayakta tutandır. '
      'O\'nu ne uyuklama ne de uyku tutar. Göklerde ve yerde ne varsa O\'nundur. '
      'O\'nun izni olmadan katında kim şefaat edebilir? Kürsüsü gökleri ve yeri kaplamıştır; '
      'onları korumak O\'na ağır gelmez. O, yücedir, büyüktür.',
  count: 1,
  source: 'Bakara 2:255',
);

const _ihlas = Dhikr(
  id: 'ihlas',
  title: 'İhlâs Sûresi',
  arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
  reading: 'Kul hüvallâhü ehad. Allâhü\'s-samed. Lem yelid ve lem yûled. Ve lem yekün lehû küfüven ehad.',
  meaning: 'De ki: O Allah birdir. Allah sameddir (her şey O\'na muhtaçtır, O hiçbir şeye muhtaç değildir). '
      'O doğurmamış ve doğmamıştır. Hiçbir şey O\'na denk değildir.',
  count: 3,
  source: 'Ebû Dâvûd, Edeb 110; Tirmizî, Deavât 117',
);

const _felak = Dhikr(
  id: 'felak',
  title: 'Felak Sûresi',
  arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِنْ شَرِّ مَا خَلَقَ ۝ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ '
      'وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ۝ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
  reading: 'Kul eûzü bi-rabbi\'l-felak. Min şerri mâ halak. Ve min şerri ğâsikın izâ vekab. '
      'Ve min şerri\'n-neffâsâti fi\'l-ukad. Ve min şerri hâsidin izâ hased.',
  meaning: 'De ki: Yarattığı şeylerin şerrinden, karanlığı çöktüğünde gecenin şerrinden, '
      'düğümlere üfleyenlerin şerrinden ve haset ettiğinde hasetçinin şerrinden sabahın Rabbine sığınırım.',
  count: 3,
  source: 'Ebû Dâvûd, Edeb 110; Tirmizî, Deavât 117',
);

const _nas = Dhikr(
  id: 'nas',
  title: 'Nâs Sûresi',
  arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝ '
      'الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ۝ مِنَ الْجِنَّةِ وَالنَّاسِ',
  reading: 'Kul eûzü bi-rabbi\'n-nâs. Meliki\'n-nâs. İlâhi\'n-nâs. Min şerri\'l-vesvâsi\'l-hannâs. '
      'Ellezî yüvesvisü fî sudûri\'n-nâs. Mine\'l-cinneti ve\'n-nâs.',
  meaning: 'De ki: İnsanların Rabbine, insanların Melikine, insanların İlahına sığınırım; '
      'insanların göğüslerine vesvese veren, cinlerden ve insanlardan olan sinsi vesvesecinin şerrinden.',
  count: 3,
  source: 'Ebû Dâvûd, Edeb 110; Tirmizî, Deavât 117',
);

const _seyyidulIstigfar = Dhikr(
  id: 'seyyidul_istigfar',
  title: 'Seyyidü\'l-İstiğfâr',
  arabic: 'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَىٰ عَهْدِكَ وَوَعْدِكَ '
      'مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي، '
      'فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
  reading: 'Allâhümme ente rabbî lâ ilâhe illâ ente, halaktenî ve ene abdük, ve ene alâ ahdike ve va\'dike '
      'mesteta\'tü, eûzü bike min şerri mâ sana\'tü, ebûü leke bi-ni\'metike aleyye, ve ebûü bi-zenbî, '
      'fağfir lî fe-innehû lâ yağfiru\'z-zünûbe illâ ente.',
  meaning: 'Allah\'ım! Sen benim Rabbimsin, Sen\'den başka ilah yoktur. Beni Sen yarattın, ben Sen\'in kulunum. '
      'Gücüm yettiğince Sana verdiğim söz ve ahid üzereyim. Yaptıklarımın şerrinden Sana sığınırım. '
      'Bana verdiğin nimetleri ve günahımı itiraf ederim. Beni bağışla; çünkü günahları Sen\'den başka '
      'bağışlayan yoktur.',
  count: 1,
  source: 'Buhârî, Deavât 2',
);

const _bismillahillezi = Dhikr(
  id: 'bismillahillezi',
  title: 'Korunma Duası',
  arabic: 'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
  reading: 'Bismillâhillezî lâ yedurru mea\'smihî şey\'ün fi\'l-ardı ve lâ fi\'s-semâi ve hüve\'s-semîu\'l-alîm.',
  meaning: 'İsmiyle birlikte yerde ve gökte hiçbir şeyin zarar veremeyeceği Allah\'ın adıyla. '
      'O, işitendir, bilendir.',
  count: 3,
  source: 'Ebû Dâvûd, Edeb 110; Tirmizî, Deavât 13',
);

const _hasbiyallah = Dhikr(
  id: 'hasbiyallah',
  title: 'Hasbiyallâh',
  arabic: 'حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ ۖ عَلَيْهِ تَوَكَّلْتُ ۖ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
  reading: 'Hasbiyallâhü lâ ilâhe illâ hû, aleyhi tevekkeltü ve hüve rabbü\'l-arşi\'l-azîm.',
  meaning: 'Allah bana yeter. O\'ndan başka ilah yoktur. Ben yalnız O\'na tevekkül ettim. '
      'O, büyük Arş\'ın Rabbidir.',
  count: 7,
  source: 'Tevbe 9:129; Ebû Dâvûd, Edeb 110',
);

const _raditu = Dhikr(
  id: 'raditu',
  title: 'Razı Oldum',
  arabic: 'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا',
  reading: 'Radîtü billâhi rabben, ve bi\'l-islâmi dînen, ve bi-Muhammedin sallallâhü aleyhi ve selleme nebiyyâ.',
  meaning: 'Rab olarak Allah\'tan, din olarak İslâm\'dan, peygamber olarak Hz. Muhammed\'den (s.a.v.) razı oldum.',
  count: 3,
  source: 'Ebû Dâvûd, Edeb 110; Tirmizî, Deavât 13',
);

const _tehlil = Dhikr(
  id: 'tehlil',
  title: 'Kelime-i Tevhid',
  arabic: 'لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
  reading: 'Lâ ilâhe illallâhü vahdehû lâ şerîke leh, lehü\'l-mülkü ve lehü\'l-hamd, ve hüve alâ külli şey\'in kadîr.',
  meaning: 'Allah\'tan başka ilah yoktur; O tektir, ortağı yoktur. Mülk O\'nundur, hamd O\'nadır. '
      'O her şeye kadirdir.',
  count: 10,
  source: 'Buhârî, Deavât 64; Müslim, Zikir 28',
);

const _tesbih = Dhikr(
  id: 'tesbih',
  title: 'Tesbih',
  arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
  reading: 'Sübhânallâhi ve bihamdihî.',
  meaning: 'Allah\'ı hamd ile tesbih ederim.',
  count: 100,
  source: 'Müslim, Zikir 29',
);

const _istigfar = Dhikr(
  id: 'istigfar',
  title: 'İstiğfar',
  arabic: 'أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ',
  reading: 'Estağfirullâhe ve etûbü ileyh.',
  meaning: 'Allah\'tan bağışlanma diler, O\'na tövbe ederim.',
  count: 100,
  source: 'Buhârî, Deavât 3; Müslim, Zikir 42',
);

const morningAdhkar = <Dhikr>[
  Dhikr(
    id: 'asbahna',
    title: 'Sabah Duası',
    arabic: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، '
        'لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
    reading: 'Asbahnâ ve asbaha\'l-mülkü lillâh, ve\'l-hamdü lillâh, lâ ilâhe illallâhü vahdehû lâ şerîke leh, '
        'lehü\'l-mülkü ve lehü\'l-hamdü ve hüve alâ külli şey\'in kadîr.',
    meaning: 'Sabaha erdik, mülk de Allah için sabaha erdi. Hamd Allah\'adır. Allah\'tan başka ilah yoktur; '
        'O tektir, ortağı yoktur. Mülk O\'nundur, hamd O\'nadır ve O her şeye kadirdir.',
    count: 1,
    source: 'Müslim, Zikir 75',
  ),
  _ayetelKursi,
  _ihlas,
  _felak,
  _nas,
  _seyyidulIstigfar,
  _bismillahillezi,
  _raditu,
  _hasbiyallah,
  _tehlil,
  _tesbih,
  _istigfar,
];

const eveningAdhkar = <Dhikr>[
  Dhikr(
    id: 'emseyna',
    title: 'Akşam Duası',
    arabic: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، '
        'لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
    reading: 'Emseynâ ve emse\'l-mülkü lillâh, ve\'l-hamdü lillâh, lâ ilâhe illallâhü vahdehû lâ şerîke leh, '
        'lehü\'l-mülkü ve lehü\'l-hamdü ve hüve alâ külli şey\'in kadîr.',
    meaning: 'Akşama erdik, mülk de Allah için akşama erdi. Hamd Allah\'adır. Allah\'tan başka ilah yoktur; '
        'O tektir, ortağı yoktur. Mülk O\'nundur, hamd O\'nadır ve O her şeye kadirdir.',
    count: 1,
    source: 'Müslim, Zikir 75',
  ),
  _ayetelKursi,
  _ihlas,
  _felak,
  _nas,
  _seyyidulIstigfar,
  Dhikr(
    id: 'euzu_kelimat',
    title: 'Tam Kelimelerle Sığınma',
    arabic: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
    reading: 'Eûzü bi-kelimâtillâhi\'t-tâmmâti min şerri mâ halak.',
    meaning: 'Yarattığı şeylerin şerrinden Allah\'ın eksiksiz kelimelerine sığınırım.',
    count: 3,
    source: 'Müslim, Zikir 54',
  ),
  _bismillahillezi,
  _raditu,
  _hasbiyallah,
  _tehlil,
  _tesbih,
  _istigfar,
];
