import 'hadith.dart';

/// Buhârî ve Müslim'den derlenmiş, Türkçe sahih hadisler. Günün hadisi bu
/// listeden seçilir; [Hadith.ref] ile sunnah.com'daki aslına bağlanır.
const List<Hadith> turkishHadiths = [
  Hadith(
    ref: 'bukhari:1',
    text: 'Ameller ancak niyetlere göredir. Herkese ancak niyet ettiği şey vardır.',
    narrator: 'Hz. Ömer (r.a.)',
    source: 'Buhârî, Bed\'ü\'l-vahy 1; Müslim, İmâre 155',
  ),
  Hadith(
    ref: 'bukhari:10',
    text: 'Müslüman, dilinden ve elinden Müslümanların emin olduğu kimsedir.',
    narrator: 'Abdullah b. Amr (r.a.)',
    source: 'Buhârî, Îmân 4',
  ),
  Hadith(
    ref: 'bukhari:13',
    text: 'Sizden biriniz, kendisi için istediğini kardeşi için de istemedikçe '
        '(gerçek anlamda) iman etmiş olmaz.',
    narrator: 'Enes b. Mâlik (r.a.)',
    source: 'Buhârî, Îmân 7; Müslim, Îmân 71',
  ),
  Hadith(
    ref: 'bukhari:6018',
    text: 'Allah\'a ve âhiret gününe iman eden kimse ya hayır söylesin ya da sussun.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Edeb 31; Müslim, Îmân 74',
  ),
  Hadith(
    ref: 'bukhari:69',
    text: 'Kolaylaştırınız, zorlaştırmayınız; müjdeleyiniz, nefret ettirmeyiniz.',
    narrator: 'Enes b. Mâlik (r.a.)',
    source: 'Buhârî, İlim 11; Müslim, Cihâd 8',
  ),
  Hadith(
    ref: 'bukhari:6114',
    text: 'Güçlü kimse, güreşte rakibini yenen değildir. Asıl güçlü kimse, '
        'öfkelendiği zaman nefsine hâkim olandır.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Edeb 76; Müslim, Birr 107',
  ),
  Hadith(
    ref: 'muslim:2564',
    text: 'Allah sizin suretlerinize ve mallarınıza bakmaz; fakat kalplerinize '
        've amellerinize bakar.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Müslim, Birr 34',
  ),
  Hadith(
    ref: 'muslim:223',
    text: 'Temizlik imanın yarısıdır.',
    narrator: 'Ebû Mâlik el-Eş\'arî (r.a.)',
    source: 'Müslim, Tahâret 1',
  ),
  Hadith(
    ref: 'bukhari:6406',
    text: 'İki kelime vardır ki dile hafif, mîzanda ağır, Rahmân\'a sevimlidir: '
        'Sübhânallâhi ve bihamdihî, Sübhânallâhi\'l-azîm.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Deavât 65; Müslim, Zikir 31',
  ),
  Hadith(
    ref: 'bukhari:6464',
    text: 'Amellerin Allah\'a en sevimli olanı, az da olsa devamlı olanıdır.',
    narrator: 'Hz. Âişe (r.anhâ)',
    source: 'Buhârî, Rikâk 18; Müslim, Müsâfirîn 218',
  ),
  Hadith(
    ref: 'bukhari:5027',
    text: 'Sizin en hayırlınız Kur\'an\'ı öğrenen ve öğretendir.',
    narrator: 'Hz. Osman (r.a.)',
    source: 'Buhârî, Fezâilü\'l-Kur\'ân 21',
  ),
  Hadith(
    ref: 'muslim:1893',
    text: 'Kim bir hayra vesile olursa, ona o hayrı yapanın sevabı kadar sevap vardır.',
    narrator: 'Ebû Mes\'ûd el-Ensârî (r.a.)',
    source: 'Müslim, İmâre 133',
  ),
  Hadith(
    ref: 'bukhari:5997',
    text: 'Merhamet etmeyene merhamet olunmaz.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Edeb 18; Müslim, Fezâil 65',
  ),
  Hadith(
    ref: 'bukhari:6133',
    text: 'Mümin, aynı delikten iki defa sokulmaz.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Edeb 83; Müslim, Zühd 63',
  ),
  Hadith(
    ref: 'muslim:2699',
    text: 'Kim ilim öğrenmek için bir yola girerse, Allah ona cennete giden '
        'yolu kolaylaştırır.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Müslim, Zikir 38',
  ),
  Hadith(
    ref: 'muslim:2588',
    text: 'Sadaka malı eksiltmez.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Müslim, Birr 69',
  ),
  Hadith(
    ref: 'muslim:55',
    text: 'Din nasihattir (samimiyettir).',
    narrator: 'Temîm ed-Dârî (r.a.)',
    source: 'Müslim, Îmân 95',
  ),
  Hadith(
    ref: 'muslim:2626',
    text: 'İyilikten hiçbir şeyi küçük görme; kardeşini güler yüzle karşılamak bile olsa.',
    narrator: 'Ebû Zer (r.a.)',
    source: 'Müslim, Birr 144',
  ),
  Hadith(
    ref: 'bukhari:6065',
    text: 'Birbirinize buğzetmeyin, haset etmeyin, sırt çevirmeyin. '
        'Ey Allah\'ın kulları, kardeş olun.',
    narrator: 'Enes b. Mâlik (r.a.)',
    source: 'Buhârî, Edeb 57; Müslim, Birr 23',
  ),
  Hadith(
    ref: 'muslim:2699',
    text: 'Kim bir müminin dünya sıkıntılarından birini giderirse, Allah da '
        'onun kıyamet günü sıkıntılarından birini giderir.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Müslim, Zikir 38',
  ),
  Hadith(
    ref: 'bukhari:24',
    text: 'Hayâ imandandır.',
    narrator: 'Abdullah b. Ömer (r.a.)',
    source: 'Buhârî, Îmân 16; Müslim, Îmân 57',
  ),
  Hadith(
    ref: 'bukhari:71',
    text: 'Allah bir kimse için hayır dilerse onu dinde anlayış sahibi kılar.',
    narrator: 'Muâviye (r.a.)',
    source: 'Buhârî, İlim 13; Müslim, Zekât 98',
  ),
  Hadith(
    ref: 'bukhari:8',
    text: 'İslâm beş temel üzerine kurulmuştur: Allah\'tan başka ilah olmadığına ve '
        'Muhammed\'in O\'nun elçisi olduğuna şahitlik etmek, namaz kılmak, zekât vermek, '
        'haccetmek ve Ramazan orucunu tutmak.',
    narrator: 'Abdullah b. Ömer (r.a.)',
    source: 'Buhârî, Îmân 1; Müslim, Îmân 21',
  ),
  Hadith(
    ref: 'bukhari:38',
    text: 'Kim inanarak ve sevabını Allah\'tan umarak Ramazan orucunu tutarsa, '
        'geçmiş günahları bağışlanır.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Îmân 28; Müslim, Müsâfirîn 175',
  ),
  Hadith(
    ref: 'bukhari:6168',
    text: 'Kişi sevdiği ile beraberdir.',
    narrator: 'Abdullah b. Mes\'ûd (r.a.)',
    source: 'Buhârî, Edeb 96; Müslim, Birr 165',
  ),
  Hadith(
    ref: 'bukhari:6416',
    text: 'Dünyada bir garip veya bir yolcu gibi ol.',
    narrator: 'Abdullah b. Ömer (r.a.)',
    source: 'Buhârî, Rikâk 3',
  ),
  Hadith(
    ref: 'muslim:91',
    text: 'Allah güzeldir, güzeli sever.',
    narrator: 'Abdullah b. Mes\'ûd (r.a.)',
    source: 'Müslim, Îmân 147',
  ),
  Hadith(
    ref: 'bukhari:6117',
    text: 'Hayâ ancak hayır getirir.',
    narrator: 'İmrân b. Husayn (r.a.)',
    source: 'Buhârî, Edeb 77; Müslim, Îmân 60',
  ),
  Hadith(
    ref: 'bukhari:1240',
    text: 'Müslümanın Müslüman üzerindeki hakkı beştir: Selamını almak, hastasını ziyaret etmek, '
        'cenazesine katılmak, davetine icabet etmek ve aksırdığında "yerhamükallah" demek.',
    narrator: 'Ebû Hüreyre (r.a.)',
    source: 'Buhârî, Cenâiz 2; Müslim, Selâm 4',
  ),
  Hadith(
    ref: 'bukhari:6011',
    text: 'Müminler birbirlerini sevmede, birbirlerine merhamet ve şefkat göstermede bir vücut '
        'gibidir. Vücudun bir organı rahatsızlanınca, diğer organlar da uykusuzluk ve ateşle '
        'ona ortak olur.',
    narrator: 'Nu\'mân b. Beşîr (r.a.)',
    source: 'Buhârî, Edeb 27; Müslim, Birr 66',
  ),
];
