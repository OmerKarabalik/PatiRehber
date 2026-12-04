import 'package:flutter/material.dart';

class SymptomOption {
  final String id;
  final String label;
  final String category;
  final IconData icon;

  const SymptomOption({
    required this.id,
    required this.label,
    required this.category,
    required this.icon,
  });
}

class DiseaseConditionMatch {
  final String id;
  final String title;
  final String urgency; // 'ACİL', 'KONTROL', 'İZLE'
  final Color urgencyColor;
  final List<String> symptomIds;
  final List<String> petTypes; // empty => all
  final String summary;
  final List<String> whatToDo;
  final String neverDo;

  const DiseaseConditionMatch({
    required this.id,
    required this.title,
    required this.urgency,
    required this.urgencyColor,
    required this.symptomIds,
    this.petTypes = const [],
    required this.summary,
    required this.whatToDo,
    required this.neverDo,
  });
}

class SymptomAnalysisService {
  static const List<String> symptomCategories = [
    'Tümü',
    'Sindirim',
    'Solunum & Baş',
    'Deri & Tüy',
    'İdrar & Genel',
  ];

  static const List<SymptomOption> allSymptoms = [
    // Sindirim
    SymptomOption(id: 'kusma', label: 'Kusma', category: 'Sindirim', icon: Icons.sick_rounded),
    SymptomOption(id: 'ishal', label: 'İshal / Sulu Dışkı', category: 'Sindirim', icon: Icons.water_drop_rounded),
    SymptomOption(id: 'kanli_diski', label: 'Kanlı / Siyah Dışkı', category: 'Sindirim', icon: Icons.warning_amber_rounded),
    SymptomOption(id: 'istahsizlik', label: 'İştahsızlık (24+ saat)', category: 'Sindirim', icon: Icons.no_food_rounded),
    SymptomOption(id: 'karin_sisligi', label: 'Karın Şişliği / Sertliği', category: 'Sindirim', icon: Icons.circle_notifications_rounded),
    SymptomOption(id: 'asiri_salya', label: 'Aşırı Salya / Yutkunma', category: 'Sindirim', icon: Icons.bubble_chart_rounded),
    // Solunum & Baş
    SymptomOption(id: 'oksuruk', label: 'Öksürük / Öğürme', category: 'Solunum & Baş', icon: Icons.air_rounded),
    SymptomOption(id: 'hapsirma_burun', label: 'Hapşırma / Burun Akıntısı', category: 'Solunum & Baş', icon: Icons.masks_rounded),
    SymptomOption(id: 'nefes_darligi', label: 'Zor / Hızlı Nefes Alma', category: 'Solunum & Baş', icon: Icons.monitor_heart_rounded),
    SymptomOption(id: 'goz_akintisi', label: 'Göz Akıntısı / Kızarıklık', category: 'Solunum & Baş', icon: Icons.visibility_rounded),
    SymptomOption(id: 'kulak_kasima', label: 'Kulak Kaşıma / Kötü Koku', category: 'Solunum & Baş', icon: Icons.hearing_rounded),
    // Deri & Tüy
    SymptomOption(id: 'kasinti_tuy', label: 'Yoğun Kaşıntı / Tüy Dökme', category: 'Deri & Tüy', icon: Icons.pets_rounded),
    SymptomOption(id: 'deri_yara', label: 'Deride Yara / Kabuk / Kızarıklık', category: 'Deri & Tüy', icon: Icons.healing_rounded),
    SymptomOption(id: 'agiz_kokusu', label: 'Kötü Ağız Kokusu / Diş Eti', category: 'Deri & Tüy', icon: Icons.sentiment_dissatisfied_rounded),
    // İdrar & Genel
    SymptomOption(id: 'sik_su_idrar', label: 'Çok Su İçme / Çok İdrar', category: 'İdrar & Genel', icon: Icons.local_drink_rounded),
    SymptomOption(id: 'idrar_zorluk', label: 'İdrarda Zorlanma / Kan', category: 'İdrar & Genel', icon: Icons.report_problem_rounded),
    SymptomOption(id: 'halsizlik', label: 'Aşırı Halsizlik / Saklanma', category: 'İdrar & Genel', icon: Icons.bedtime_rounded),
    SymptomOption(id: 'ates_titreme', label: 'Yüksek Ateş / Titreme', category: 'İdrar & Genel', icon: Icons.thermostat_rounded),
    SymptomOption(id: 'topallama', label: 'Topallama / Dokununca Ağrı', category: 'İdrar & Genel', icon: Icons.directions_walk_rounded),
    SymptomOption(id: 'denge_nobet', label: 'Denge Kaybı / Nöbet / Bayılma', category: 'İdrar & Genel', icon: Icons.emergency_rounded),
  ];

  static const List<DiseaseConditionMatch> conditions = [
    DiseaseConditionMatch(
      id: 'gdv_bloat',
      title: 'Mide Dönmesi (GDV) / Akut Tıkanıklık Riski',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['karin_sisligi', 'kusma', 'asiri_salya', 'halsizlik', 'nefes_darligi'],
      petTypes: ['Köpek', 'Tavşan'],
      summary: 'Karın şişliği ile birlikte boş öğürme, salya veya halsizlik varsa mide dönmesi veya bağırsak tıkanıklığı olabilir. Dakikalar bile hayati önem taşır.',
      whatToDo: [
        'Hiç vakit kaybetmeden en yakın 24 saat açık acil veteriner kliniğine gidin.',
        'Yolda hayvanı sakin tutun, karnına bastırmayın ve sırt üstü yatırmayın.',
      ],
      neverDo: 'Asla su, mama veya insan ilacı içirmeyin; bekleyip geçmesini ummayın.',
    ),
    DiseaseConditionMatch(
      id: 'zehirlenme',
      title: 'Zehirlenme veya Yabancı Cisim Yutma Riski',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['kusma', 'asiri_salya', 'denge_nobet', 'ates_titreme', 'ishal', 'halsizlik'],
      summary: 'Ani başlayan şiddetli kusma, salya akışı, titreme veya denge kaybı zehirli gıda/bitki/kimyasal teması işareti olabilir.',
      whatToDo: [
        'Şüphelendiğiniz yiyecek, bitki veya kimyasalın paketini/fotoğrafını yanınıza alıp hemen veterinere gidin.',
        'Ağzında kalıntı varsa temiz nemli bezle nazikçe silin.',
      ],
      neverDo: 'Veteriner söylemeden süt içirmeyin veya tuzlu suyla kusturmaya çalışmayın.',
    ),
    DiseaseConditionMatch(
      id: 'parvo_enterit',
      title: 'Viral Bağırsak Enfeksiyonu (Parvovirüs / Kanlı İshal)',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['kanli_diski', 'ishal', 'kusma', 'halsizlik', 'istahsizlik', 'ates_titreme'],
      petTypes: ['Köpek', 'Kedi'],
      summary: 'Özellikle yavru veya aşısız hayvanlarda kanlı/kötü kokulu ishal, kusma ve halsizlik hızla sıvı kaybına yol açar.',
      whatToDo: [
        'Aynı gün içinde acil veteriner müdahalesi ve serum tedavisi için başvurun.',
        'Evdeki diğer hayvanlardan izole edin ve temas eden yüzeyleri çamaşır suyu ile dezenfekte edin.',
      ],
      neverDo: 'Evde kendi başınıza antibiyotik veya insan ishal ilacı vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'idrar_tikanma',
      title: 'İdrar Yolu Enfeksiyonu / İdrar Kesesi Taşı & Tıkanıklık',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['idrar_zorluk', 'halsizlik', 'kusma', 'istahsizlik'],
      petTypes: ['Kedi', 'Köpek'],
      summary: 'Kum kabına sık gidip idrar yapamama, miyavlama/inleme veya idrarda kan görülmesi (özellikle erkek kedilerde) hayati idrar yolu tıkanıklığı olabilir.',
      whatToDo: [
        '24 saat içinde idrar çıkışı yoksa ACİL veterinere gidin (mesane yırtılması riski).',
        'Su tüketimini takip edin ve stres faktörlerini azaltın.',
      ],
      neverDo: 'İdrar yapamayan hayvana zorla su içirmeye çalışmayın, beklemeyin.',
    ),
    DiseaseConditionMatch(
      id: 'solunum_enf',
      title: 'Üst Solunum Yolu Enfeksiyonu / Bronşit / Astım',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['oksuruk', 'hapsirma_burun', 'goz_akintisi', 'nefes_darligi', 'halsizlik'],
      summary: 'Burun/göz akıntısı, hapşırma veya öksürük; kedi nezlesi, kennel cough veya kuşlarda/kemirgenlerde soğuk algınlığı-zatürre başlangıcı olabilir.',
      whatToDo: [
        'Veteriner hekimden muayene randevusu alın; nefes darlığı varsa acile gidin.',
        'Ortamı cereyansız, ılık ve tozsuz tutun; göz/burun akıntısını ılık nemli pamukla silin.',
      ],
      neverDo: 'İnsan soğuk algınlığı veya öksürük şuruplarını kesinlikle vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'gastrit',
      title: 'Mide Hassasiyeti / Gastrit / Hafif Gıda Bozukluğu',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kusma', 'ishal', 'istahsizlik', 'halsizlik'],
      summary: 'Bozuk mama, hızlı yemek yeme veya ani mama değişikliği mide-bağırsak hassasiyetine yol açabilir. 24 saati geçerse veteriner gerekir.',
      whatToDo: [
        'Veterinerinize danışarak 6-12 saat mideyi dinlendirip az az taze su sunun.',
        'Haşlanmış yağsız tavuk göğsü ve pirinç gibi hafif öğünlere kademeli geçin.',
      ],
      neverDo: 'Süt, yağlı ev yemeği veya baharatlı gıdalar vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'bobrek_diyabet',
      title: 'Böbrek Rahatsızlığı veya Diyabet (Şeker) Riski',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['sik_su_idrar', 'istahsizlik', 'halsizlik', 'kusma', 'agiz_kokusu'],
      summary: 'Normalden çok fazla su içme, sık idrar yapma, kilo kaybı ve ağızda amonyak/aseton kokusu böbrek veya diyabet belirtisidir.',
      whatToDo: [
        'Veterinerde kan ve idrar tahlili yaptırın; erken teşhis ömrü uzatır.',
        'Önünden taze ve temiz suyu asla eksik etmeyin.',
      ],
      neverDo: 'Su kısıtlaması yapmayın ve şekerli/tuzlu ödüller vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'deri_alerji_mantar',
      title: 'Gıda/Çevre Alerjisi, Mantar veya Dış Parazit (Pire/Uyuz)',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kasinti_tuy', 'deri_yara', 'kulak_kasima'],
      summary: 'Bölgesel tüy dökülmesi, kızarıklık, kepeklenme veya sürekli kaşınma pire, mantar ya da alerji kaynaklıdır.',
      whatToDo: [
        'Dış parazit damlasının güncel olup olmadığını kontrol edin ve deri kazıntısı/muayene için veterinere gidin.',
        'Yaralı bölgeyi yalamasını önlemek için gerekirse geçici koruyucu yaka kullanın.',
      ],
      neverDo: 'İnsanlar için üretilen kortizonlu veya mantar kremlerini sürmeyin (yalayınca zehirlenir).',
    ),
    DiseaseConditionMatch(
      id: 'kulak_enf',
      title: 'Kulak Enfeksiyonu veya Kulak Uyuzu (Otodectes)',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kulak_kasima', 'denge_nobet'],
      summary: 'Kafayı sürekli yana eğme, kulak sallama, kulak içinde siyah-kahverengi kir ve kötü koku kulak enfeksiyonu işaretidir.',
      whatToDo: [
        'Veteriner muayenesi ile kulak zarı kontrol edilip uygun damla reçete edilmelidir.',
        'Sadece veteriner onaylı kulak temizleme solüsyonu ile dış kulak kepçesini silin.',
      ],
      neverDo: 'Kulak çubuğunu (pamuklu çubuk) kulak kanalının içine sokmayın ve su kaçırmayın.',
    ),
    DiseaseConditionMatch(
      id: 'dis_sorunu',
      title: 'Diş Taşı, Diş Eti İltihabı veya Ağız Yarası',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['agiz_kokusu', 'asiri_salya', 'istahsizlik'],
      summary: 'Mama yerken ağzından düşürme, tek taraflı çiğneme, kötü koku ve salya diş/diş eti iltihabından kaynaklanabilir.',
      whatToDo: [
        'Veteriner kontrolünde ağız ve diş muayenesi yaptırın.',
        'Kuru mama yemekte zorlanıyorsa geçici olarak ılık suyla yumuşatılmış mama veya yaş mama verin.',
      ],
      neverDo: 'İnsan diş macunu kullanmayın (florür ve ksilitol hayvanlar için zehirlidir).',
    ),
    DiseaseConditionMatch(
      id: 'eklem_travma',
      title: 'Eklem Ağrısı, Burkulma veya Tırnak/Pati Yaralanması',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['topallama', 'halsizlik'],
      summary: 'Bir ayağa basamama, zıplamaktan kaçınma veya dokununca tepki verme burkulma, kırık veya pati arası yabancı cisim kaynaklı olabilir.',
      whatToDo: [
        'Pati altını ve parmak aralarını diken, cam veya kıymık var mı diye nazikçe kontrol edin.',
        '24 saat içinde düzelmezse veya şişlik varsa röntgen için veterinere gidin.',
      ],
      neverDo: 'İnsan ağrı kesicileri (Parol, Majezik, Aspirin vb.) ASLA vermeyin — ölümcül zehirlenmeye yol açar!',
    ),
    DiseaseConditionMatch(
      id: 'kus_solunum_stres',
      title: 'Kuşlarda Kabarma, İshal veya Solunum Sıkıntısı',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['halsizlik', 'nefes_darligi', 'ishal', 'istahsizlik', 'hapsirma_burun'],
      petTypes: ['Kuş'],
      summary: 'Kuşlar hastalıkları son ana kadar gizler. Tüyleri kabartıp kafes dibinde durma ve kuyruk sekmesi acil veteriner gerektirir.',
      whatToDo: [
        'Kafesi hemen ılık, cereyansız ve sessiz bir ortama alın (26-28°C idealdir).',
        'Kanatlı uzmanlığı olan bir veteriner kliniğine vakit kaybetmeden ulaşın.',
      ],
      neverDo: 'Rüzgarlı/soğuk odada bırakmayın ve antibiyotikli suları rastgele kullanmayın.',
    ),
  ];

  /// Seçilen belirti ID'lerine ve hayvan türüne göre en olası durumları puanlayıp sıralar.
  static List<MapEntry<DiseaseConditionMatch, int>> analyzeSymptoms({
    required Set<String> selectedIds,
    required String petType,
  }) {
    if (selectedIds.isEmpty) return [];

    final List<MapEntry<DiseaseConditionMatch, int>> matches = [];
    for (final c in conditions) {
      if (c.petTypes.isNotEmpty && !c.petTypes.contains(petType)) {
        // Başka türe özel bir durum ama diğer hayvanları tamamen gizlemeyelim; sadece önceliği düşürelim
      }
      final hitCount = c.symptomIds.where((id) => selectedIds.contains(id)).length;
      if (hitCount > 0) {
        final bonus = (c.petTypes.isEmpty || c.petTypes.contains(petType)) ? 1 : 0;
        matches.add(MapEntry(c, hitCount * 10 + bonus));
      }
    }

    matches.sort((a, b) {
      final scoreCmp = b.value.compareTo(a.value);
      if (scoreCmp != 0) return scoreCmp;
      if (a.key.urgency == 'ACİL' && b.key.urgency != 'ACİL') return -1;
      if (b.key.urgency == 'ACİL' && a.key.urgency != 'ACİL') return 1;
      return 0;
    });

    return matches;
  }

  /// Hayvan türüne özel öğretici hastalık ve reaksiyon rehberi kartları
  static List<Map<String, String>> getGuidesForPet(String petType) {
    switch (petType) {
      case 'Köpek':
        return [
          {
            'topic': 'Acil Durumlar',
            'title': 'Mide Dönmesi (Bloat) Nasıl Anlaşılır?',
            'desc': 'Özellikle büyük ırklarda yemekten hemen sonra koşunca karın hızla şişer, köpek kusmaya çalışır ama çıkaramaz. Hayati acil durumdur!',
          },
          {
            'topic': 'Sindirim',
            'title': 'Yavrularda Kanlı İshal (Parvo) Tehlikesi',
            'desc': 'Aşısı tamamlanmamış yavrularda kötü kokulu kanlı ishal, kusma ve halsizlik görülürse aynı gün serum tedavisi şarttır.',
          },
          {
            'topic': 'Solunum',
            'title': 'Köpek Öksürüğü (Kennel Cough)',
            'desc': 'Boğazına bir şey takılmış gibi "hööök" şeklinde kuru öksürük yapar. Bulaşıcıdır, veteriner kontrolü gerekir.',
          },
          {
            'topic': 'Deri & Tüy',
            'title': 'Pati Yalama ve Kulak Sallama',
            'desc': 'Sürekli pati yalamak gıda alerjisi veya stres; kulak sallamak ve kahverengi akıntı ise kulak enfeksiyonu işaretidir.',
          },
        ];
      case 'Kedi':
        return [
          {
            'topic': 'Acil Durumlar',
            'title': 'Kum Kabına Gidip İdrar Yapamama',
            'desc': 'Kedi sık sık kuma girip ağlıyor ama çiş çıkmıyorsa idrar yolu tıkanmış olabilir. 24 saat içinde müdahale edilmezse hayati risk taşır!',
          },
          {
            'topic': 'Sindirim',
            'title': 'Tüy Yumağı Kusması vs Hastalık Kusması',
            'desc': 'Ayda 1-2 kez tüy yumağı çıkarması normaldir; ancak sarı köpük, mama veya günde 2+ kez kusma gastrit/tıkanıklık belirtisidir.',
          },
          {
            'topic': 'İdrar & Böbrek',
            'title': 'Yaşlı Kedilerde Çok Su İçme',
            'desc': 'Kedi su kabının başından ayrılmıyorsa böbrek yetmezliği, diyabet veya hipertiroidi açısından kan tahlili yaptırılmalıdır.',
          },
          {
            'topic': 'Solunum',
            'title': 'Göz ve Burun Akıntısı (Kedi Nezlesi)',
            'desc': 'Çapaklı gözler, hapşırma ve iştahsızlık üst solunum yolu viral enfeksiyonudur. Yavrularda göz kaybına yol açmadan tedavi edilmelidir.',
          },
        ];
      case 'Kuş':
        return [
          {
            'topic': 'Acil Durumlar',
            'title': 'Tüylerini Kabartıp Kafes Dibinde Uyuma',
            'desc': 'Kuşlar hastalığı gizler; yerde kabarık duruyorsa durumu ciddidir. Sıcak, cereyansız ortama alıp kanatlı veterinerine götürün.',
          },
          {
            'topic': 'Solunum',
            'title': 'Kuyruk Sekmesi ve Ağız Açık Nefes',
            'desc': 'Her nefeste kuyruğu aşağı yukarı sallanıyorsa solunum yolu enfeksiyonu veya hava kesesi akarı olabilir.',
          },
          {
            'topic': 'Deri & Tüy',
            'title': 'Gaga Kenarında Kabuklanma (Mantar)',
            'desc': 'Gaga ve ayaklarda beyaz/sarı süngerimsi kabuklanma "Scaly Face" mantarıdır. Veteriner kremiyle kolayca iyileşir.',
          },
        ];
      case 'Tavşan':
        return [
          {
            'topic': 'Acil Durumlar',
            'title': 'GI Stasis (Bağırsak Durması) – 12 Saat Kuralı',
            'desc': 'Tavşan 12 saat yemek yemez ve dışkılamazsa bağırsakları durmuş demektir. Hayati acildir; hemen veterinere gidilmelidir!',
          },
          {
            'topic': 'Sindirim',
            'title': 'Diş Uzaması ve Salya Akışı',
            'desc': 'Tavşanların dişleri ömür boyu uzar. Saman yemeyen tavşanın dişleri uzayıp yanağını yaralar, salya ve iştahsızlık yapar.',
          },
        ];
      case 'Hamster':
        return [
          {
            'topic': 'Acil Durumlar',
            'title': 'Islak Kuyruk (Wet Tail) Hastalığı',
            'desc': 'Kuyruk çevresi ıslak/dışkılı, kambur duruşlu ve iştahsız hamsterda stres kaynaklı ölümcül ishal olabilir. Acil veteriner gerekir.',
          },
          {
            'topic': 'Solunum',
            'title': 'Kış Uykusu mu, Donma/Şok mu?',
            'desc': 'Oda 15°C altına düşerse hamster hareketsiz kalır (torpor). Yavaşça avuç içinde ısıtın; soğukta bırakmayın.',
          },
        ];
      case 'Balık':
        return [
          {
            'topic': 'Deri & Tüy',
            'title': 'Beyaz Benek Hastalığı (Ich)',
            'desc': 'Vücutta ve yüzgeçlerde tuz tanesi gibi beyaz noktalar ve taşlara sürtünme varsa parazittir. Su ısısını kademeli artırıp ilaç uygulanır.',
          },
          {
            'topic': 'Solunum',
            'title': 'Su Yüzeyinde Hava Almaya Çalışma',
            'desc': 'Balıklar sürekli yüzeyden nefes alıyorsa suda oksijen azalmış veya amonyak/nitrit zehirlenmesi başlamıştır. Acil %30 su değişimi yapın.',
          },
        ];
      default:
        return [
          {
            'topic': 'Acil Durumlar',
            'title': '24 Saat İştahsızlık ve Saklanma',
            'desc': 'Evcil dostunuz normal rutininden kopup 24 saatten uzun süre yemek yemez ve tepki vermezse mutlaka veteriner kontrolü gerekir.',
          },
        ];
    }
  }
}
