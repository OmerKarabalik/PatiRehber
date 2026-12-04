import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../localization/app_language.dart';
import '../theme/app_theme.dart';

class NutritionTeachingSection extends StatefulWidget {
  final String selectedPetType;
  final String selectedPetName;

  const NutritionTeachingSection({
    super.key,
    required this.selectedPetType,
    required this.selectedPetName,
  });

  @override
  State<NutritionTeachingSection> createState() => _NutritionTeachingSectionState();
}

class _NutritionTeachingSectionState extends State<NutritionTeachingSection> {
  String _activePetTab = 'Seçili Dost';
  String _activeCategoryTab = 'Tümü';

  static const List<String> _petTabs = [
    'Seçili Dost',
    'Köpek',
    'Kedi',
    'Kuş',
    'Tavşan',
    'Hamster',
    'Balık',
  ];

  static const List<String> _categoryTabs = [
    'Tümü',
    'Ana Öğün',
    'Ev Yapımı Doğal',
    'Sebze & Meyve',
    'Ödül & Takviye',
    'Yaşa Göre',
  ];

  static const Map<String, List<Map<String, String>>> _recipesByPet = {
    'Köpek': [
      {
        'category': 'Ana Öğün',
        'title': 'Kuru Mama + Ilık Su / Et Suyu Kombinasyonu',
        'how': 'Kuru mamanın üzerine 2-3 yemek kaşığı ılık su veya tuzsuz haşlama et suyu gezdirip 2 dakika bekleyin.',
        'amount': 'Her ana öğünde (günde 2 kez, yavrularda 3-4 kez).',
        'benefit': 'Sindirimi kolaylaştırır, su tüketimini artırır ve seçici köpeklerin iştahını açar.',
      },
      {
        'category': 'Ev Yapımı Doğal',
        'title': 'Haşlanmış Yağsız Tavuk Göğsü & Pirinç',
        'how': 'Derisiz, kemiksiz tavuk göğsünü tuz ve yağ koymadan haşlayıp didikleyin; lapa beyaz pirinçle karıştırın.',
        'amount': 'Haftada 2 kez ödül öğünü veya mide hassasiyetinde ana öğün yerine.',
        'benefit': 'Yüksek sindirilebilir protein sağlar, mide ve bağırsakları yormadan toparlar.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Haşlanmış Balkabağı & Havuç Püresi',
        'how': 'Çekirdeksiz balkabağını veya havucu buharda yumuşatıp çatalla ezin, soğuyunca mamaya karıştırın.',
        'amount': 'Küçük ırkta 1 tatlı kaşığı, büyük ırkta 2 yemek kaşığı (haftada 2-3 gün).',
        'benefit': 'Doğal lif kaynağıdır; hem kabızlığı hem hafif ishali dengeler.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Ev Yapımı Kefir veya Laktozsuz Yoğurt',
        'how': 'Şekersiz ve sade kefir/yoğurdu oda sıcaklığına getirip mama kabına ekleyin.',
        'amount': 'Haftada 2 kez 1-2 yemek kaşığı.',
        'benefit': 'Bağırsak florasını güçlendirir, bağışıklığı ve tüy sağlığını destekler.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Çekirdeksiz Elma & Yaban Mersini',
        'how': 'Elmanın çekirdeklerini ve sapını mutlaka çıkarıp küp küp doğrayın; taze verin.',
        'amount': 'Günde 2-3 küçük dilim veya 4-5 adet yaban mersini.',
        'benefit': 'Antioksidan ve C vitamini verir, dişleri doğal olarak temizlemeye yardım eder.',
      },
      {
        'category': 'Yaşa Göre',
        'title': 'Yavru vs Yetişkin vs Yaşlı Köpek Beslemesi',
        'how': 'Yavrulara (2-12 ay) yüksek proteinli küçük taneli mama 3-4 öğün; yetişkinlere 2 öğün; 7+ yaşlılara düşük yağlı eklem destekli mama verin.',
        'amount': 'Mama kabını 15 dakika sonra kaldırarak düzenli yeme alışkanlığı kazandırın.',
        'benefit': 'Obeziteyi önler, kemik gelişimini ve yaşlılıkta böbrek sağlığını korur.',
      },
    ],
    'Kedi': [
      {
        'category': 'Ana Öğün',
        'title': 'Kuru Mama + Günlük Yaş Mama Dengesi',
        'how': 'Kediler susuzluk hissi zayıf canlılardır. Sabah-akşam kuru mama yanında günde 1 küçük porsiyon oda sıcaklığında yaş mama sunun.',
        'amount': 'Günde 1/2 veya 1 tam poşet (85g) yaş mama + günlük gramajda kuru mama.',
        'benefit': 'Böbrek ve idrar yolu taşlarına karşı hayati sıvı desteği sağlar.',
      },
      {
        'category': 'Ev Yapımı Doğal',
        'title': 'Tuzsuz Haşlanmış Tavuk / Hindi & Et Suyu',
        'how': 'Kemiksiz, derisiz tavuk veya hindi göğsünü sadece suda haşlayıp minik parçalara ayırın, kendi suyuyla verin.',
        'amount': 'Haftada 2-3 kez, 1-2 yemek kaşığı.',
        'benefit': 'Katkısız taurin/protein kaynağıdır; iştahsız kediler için harika destek sağlar.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Haşlanmış Kabak veya Kedi Çimi (Buğday Çimi)',
        'how': 'Saksıda yetiştirilen taze kedi çimini serbestçe kemirmesine izin verin veya 1 çay kaşığı haşlanmış balkabağını mamasına karıştırın.',
        'amount': 'Haftada 2 kez 1 çay kaşığı püre veya taze çim.',
        'benefit': 'Midede biriken tüy yumaklarının dışarı atılmasını kolaylaştırır.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Haşlanmış Yumurta Sarısı & Malt Macunu',
        'how': 'Tam pişmiş yumurtanın sadece sarısını ufalayıp mamasına serpin; tüy döküm dönemlerinde malt macunu verin.',
        'amount': 'Haftada 1 kez yarım yumurta sarısı.',
        'benefit': 'Tüyleri ipek gibi parlatır, tüy yumağı kusmasını azaltır.',
      },
      {
        'category': 'Yaşa Göre',
        'title': 'Kısırlaştırılmış Kedi & Yavru Kedi Farkı',
        'how': 'Kısır kedilerde kilo ve idrar taşı riski arttığı için mutlaka düşük kalorili "Sterilised" mama kullanın; yavrulara 12 aya kadar "Kitten" mama verin.',
        'amount': 'Kısır kedilerde günlük gramajı tartarak porsiyonlayın, sınırsız doldurmayın.',
        'benefit': 'Diyabet, obezite ve idrar yolu tıkanıklığı riskini %70 azaltır.',
      },
    ],
    'Kuş': [
      {
        'category': 'Ana Öğün',
        'title': 'Tohum Karışımı + Kalamar Kemiği + Grit Kumu',
        'how': 'Yemlikte taze aspur, sarı/kızıl darı karışımı bulundurun. Kafeste mutlaka gaga taşı ve kalamar kemiği asılı olsun.',
        'amount': 'Günlük 1-2 tatlı kaşığı yem; kabukları her gün üfleyip tazeleyin.',
        'benefit': 'Kalsiyum ve mineral ihtiyacını karşılar, sindirimi ve gaga sağlığını korur.',
      },
      {
        'category': 'Ev Yapımı Doğal',
        'title': 'Yumurta Maması (Protein & Enerji Desteği)',
        'how': 'Haşlanmış yumurtayı kabuğuyla ezin, içine 1 çay kaşığı rendelenmiş havuç ve irmik/galeta karıştırın (2 saat sonra kafesten alın).',
        'amount': 'Tüy dökümünde haftada 2 kez, normalde haftada 1 kez 1 çay kaşığı.',
        'benefit': 'Tüy değişiminde güç verir, yavru ve anne kuşları destekler.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Yıkanmış & Kurulanmış Yeşillik ve Sebze',
        'how': 'Brokoli, havuç, kapya biber, marul ve maydanoz sapını iyice yıkayıp kuruladıktan sonra mandalla kafese takın.',
        'amount': 'Haftada 2-3 kez küçük bir dal veya parça (ıslak vermeyin, ishal yapar).',
        'benefit': 'A ve C vitamini ile doğal bağışıklık ve canlı tüy rengi sağlar.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Dal Darı (Kızıl / Sarı)',
        'how': 'Eğitim ve ele alıştırma sırasında elinizden küçük bir parça dal darı uzatın.',
        'amount': 'Haftada 1-2 dal (aşırı verilirse normal yemi bırakabilir).',
        'benefit': 'Güven bağını kurar, stresli kuşları sakinleştirir.',
      },
    ],
    'Tavşan': [
      {
        'category': 'Ana Öğün',
        'title': '%80 Taze Kuru Çayır Otu (Timothy / Saman)',
        'how': 'Tavşanın diyetinin temeli sınırsız kuru ottur. Kafesinde 24 saat temiz, küfsüz ve tozsuz kuru ot bulundurun.',
        'amount': 'Sınırsız (vücut büyüklüğü kadar günlük tüketim).',
        'benefit': 'Sürekli uzayan dişleri törpüler ve bağırsakların durmasını (GI Stasis) engeller.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Koyu Yeşil Yapraklı Taze Sebze Tabağı',
        'how': 'Roka, dereotu, maydanoz, marul (kıvırcık/romaine - göbek marul hariç) ve nane yapraklarını yıkayıp kurulayın.',
        'amount': 'Günlük 1 kase kadar yaprak yeşillik; havuç/elmayı sadece haftada 2 küçük dilim ödül olarak verin.',
        'benefit': 'Su ve vitamin ihtiyacını karşılar, şekersiz doğal lif sağlar.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Kuru Elma Dalı & Meyve Ödülü',
        'how': 'Havuç, çilek veya çekirdeksiz elmadan çok ince 1 dilim verin; kemirme ihtiyacı için doğal elma/armut dalı sunun.',
        'amount': 'Haftada 2 kez küçük bir ödül dilimi (şekerli gıdalar ishal yapar).',
        'benefit': 'Diş sağlığını destekler ve eğitim/ele alıştırmada güvenli ödül olur.',
      },
      {
        'category': 'Yaşa Göre',
        'title': 'Yavru (Yonca) vs Yetişkin (Timothy) Otu',
        'how': '6 aydan küçük yavru tavşanlara büyüme için yonca (alfalfa) otu; 6 aydan büyüklere böbrek taşını önlemek için Timothy/çayır otu verin.',
        'amount': 'Pelet yemi günde 1-2 yemek kaşığı ile sınırlayın.',
        'benefit': 'Yetişkinlerde idrar çamuru ve mesane taşı riskini önler.',
      },
    ],
    'Hamster': [
      {
        'category': 'Ana Öğün',
        'title': 'Dengeli Tahıl & Tohum Karışımı + Pelet',
        'how': 'Sadece ay çekirdeği seçmesini önlemek için yem kabını tamamen bitirene kadar yeniden doldurmayın.',
        'amount': 'Günde 1-2 tatlı kaşığı.',
        'benefit': 'Karaciğer yağlanmasını ve seçici beslenmeyi önler.',
      },
      {
        'category': 'Ev Yapımı Doğal',
        'title': 'Haşlanmış Yumurta Akı veya Tuzsuz Tavuk',
        'how': 'Haşlanmış yumurtanın beyazından nohut tanesi kadar kesin veya tuzsuz haşlanmış tavuk lifi verin.',
        'amount': 'Haftada 1-2 kez çok küçük porsiyon.',
        'benefit': 'Kemirgenler için gerekli hayvansal proteini sağlar.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Salatalık, Brokoli ve Kabak Küpleri',
        'how': 'Oda sıcaklığında taze sebzeden tırnak ucu büyüklüğünde kesin; yemediğini 4 saat içinde kafesten alın.',
        'amount': '2-3 günde 1 küçük parça.',
        'benefit': 'Vitamin desteği verir; sulu gıdaların fazlası ıslak kuyruk ishali yapabileceği için az verilir.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Tuzsuz Ay Çekirdeği & Kurutulmuş Un Kurdu',
        'how': 'Elinizden tuzsuz/kavrulmamış ay çekirdeği veya kurutulmuş un kurdu uzatarak güven bağını güçlendirin.',
        'amount': 'Günde 1-2 adet çekirdek (yağlı tohumların fazlası obezite yapar).',
        'benefit': 'Hem protein/E vitamini sağlar hem de hamsterın elinize alışmasını hızlandırır.',
      },
    ],
    'Balık': [
      {
        'category': 'Ana Öğün',
        'title': '2 Dakika Kuralı ile Pul / Granül Yem',
        'how': 'Balıkların 2 dakika içinde tamamen yiyebileceği kadar az yem atın. Dibe çöküp kalan yem suyu zehirler.',
        'amount': 'Günde 1-2 kez çok az (haftada 1 gün aç bırakıp sindirimi dinlendirin).',
        'benefit': 'Amonyak patlamasını ve yüzme kesesi şişmesini önler.',
      },
      {
        'category': 'Sebze & Meyve',
        'title': 'Haşlanmış Kabuksuz Bezelye (Japon / Dip Balıkları)',
        'how': '1 adet bezelyeyi haşlayıp dış kabuğunu soyun ve minicik parçalara bölüp verin.',
        'amount': 'Haftada 1 kez.',
        'benefit': 'Kabızlığı ve yüzme kesesi dengesizliğini doğal olarak çözer.',
      },
      {
        'category': 'Ödül & Takviye',
        'title': 'Dondurulmuş / Kurutulmuş Artemia & Kan Kurdu',
        'how': 'Etçil veya hepçil akvaryum balıklarına haftada 1 kez az miktarda artemia/su piresi verin.',
        'amount': 'Haftada 1 kez (2 dakikada bitecek kadar).',
        'benefit': 'Balıkların doğal renklerini canlandırır ve üreme/bağışıklık kondisyonunu artırır.',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final appLang = AppLanguage.of(context);
    final effectivePet = _activePetTab == 'Seçili Dost' ? widget.selectedPetType : _activePetTab;
    final allItems = _recipesByPet[effectivePet] ?? _recipesByPet['Köpek']!;
    final filtered = _activeCategoryTab == 'Tümü'
        ? allItems
        : allItems.where((item) => item['category'] == _activeCategoryTab).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(Icons.menu_book_rounded, color: Color(0xFFE67E22), size: 22),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appLang.translateDynamic('Ne Yedirelim? Pratik Beslenme Rehberi'),
                    style: TextStyle(fontSize: 16.5.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                  ),
                  Text(
                    '${widget.selectedPetName} ${appLang.translateDynamic('için çeşit çeşit tarif, porsiyon ve yedirme rehberi')}',
                    style: TextStyle(fontSize: 11.5.sp, color: AppTheme.textLight),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: _petTabs.map((pet) {
              final isSel = _activePetTab == pet;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: ChoiceChip(
                  label: Text(
                    pet == 'Seçili Dost' ? appLang.translate('selected_pet') : appLang.translatePetType(pet),
                    style: TextStyle(
                      color: isSel ? Colors.white : AppTheme.textDark,
                      fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                  ),
                  selected: isSel,
                  selectedColor: const Color(0xFFE67E22),
                  backgroundColor: Colors.white,
                  onSelected: (s) {
                    if (s) setState(() => _activePetTab = pet);
                  },
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 8.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: _categoryTabs.map((cat) {
              final isSel = _activeCategoryTab == cat;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: ChoiceChip(
                  label: Text(
                    appLang.translateDynamic(cat),
                    style: TextStyle(
                      color: isSel ? Colors.white : const Color(0xFFD35400),
                      fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                      fontSize: 11.5.sp,
                    ),
                  ),
                  selected: isSel,
                  selectedColor: const Color(0xFFD35400),
                  backgroundColor: const Color(0xFFFFF8E1),
                  onSelected: (s) {
                    if (s) setState(() => _activeCategoryTab = cat);
                  },
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 12.h),
        if (filtered.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h),
            child: Center(
              child: Text(
                appLang.translateDynamic('Bu kategoride henüz özel tarif eklenmedi, Tümü sekmesine bakabilirsiniz.'),
                style: TextStyle(color: Colors.grey, fontSize: 12.5.sp),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...filtered.map((item) => _buildRecipeCard(item, appLang)),
      ],
    );
  }

  Widget _buildRecipeCard(Map<String, String> item, AppLanguage appLang) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: const Color(0xFFE67E22).withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  appLang.translateDynamic(item['category']!),
                  style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: const Color(0xFFD35400)),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLang.translateDynamic(item['title']!),
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          _buildInfoLine(
            icon: Icons.restaurant_rounded,
            color: const Color(0xFF1B5E20),
            label: appLang.translateDynamic('Nasıl Yedirilir:'),
            text: appLang.translateDynamic(item['how']!),
          ),
          SizedBox(height: 6.h),
          _buildInfoLine(
            icon: Icons.scale_rounded,
            color: const Color(0xFFE67E22),
            label: appLang.translateDynamic('Miktar & Sıklık:'),
            text: appLang.translateDynamic(item['amount']!),
          ),
          SizedBox(height: 6.h),
          _buildInfoLine(
            icon: Icons.favorite_rounded,
            color: const Color(0xFF2980B9),
            label: appLang.translateDynamic('Neden Faydalı:'),
            text: appLang.translateDynamic(item['benefit']!),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoLine({
    required IconData icon,
    required Color color,
    required String label,
    required String text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: color),
        SizedBox(width: 6.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 12.sp, color: AppTheme.textDark, height: 1.4),
              children: [
                TextSpan(text: '$label ', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
