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

class SymptomCategoryMeta {
  final String name;
  final IconData icon;
  final Color color;

  const SymptomCategoryMeta({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class SymptomAnalysisService {
  static const List<SymptomCategoryMeta> symptomCategoryList = [
    SymptomCategoryMeta(name: 'Sindirim & Mide', icon: Icons.sick_rounded, color: Color(0xFFE67E22)),
    SymptomCategoryMeta(name: 'Solunum & Boğaz', icon: Icons.air_rounded, color: Color(0xFF2980B9)),
    SymptomCategoryMeta(name: 'Göz, Kulak & Ağız', icon: Icons.visibility_rounded, color: Color(0xFF8E44AD)),
    SymptomCategoryMeta(name: 'Deri, Tüy & Şişlik', icon: Icons.pets_rounded, color: Color(0xFFD35400)),
    SymptomCategoryMeta(name: 'İdrar, Böbrek & Ateş', icon: Icons.local_drink_rounded, color: Color(0xFFC0392B)),
    SymptomCategoryMeta(name: 'Hareket, Eklem & Sinir', icon: Icons.directions_walk_rounded, color: Color(0xFF16A085)),
    SymptomCategoryMeta(name: 'Kuş, Kemirgen & Balık Özel', icon: Icons.flutter_dash_rounded, color: Color(0xFF2E7D32)),
  ];

  static const List<SymptomOption> allSymptoms = [
    // 1. Sindirim & Mide
    SymptomOption(id: 'kusma', label: 'Kusma', category: 'Sindirim & Mide', icon: Icons.sick_rounded),
    SymptomOption(id: 'ishal', label: 'İshal / Sulu Dışkı', category: 'Sindirim & Mide', icon: Icons.water_drop_rounded),
    SymptomOption(id: 'kanli_diski', label: 'Kanlı / Siyah Dışkı', category: 'Sindirim & Mide', icon: Icons.warning_amber_rounded),
    SymptomOption(id: 'kabizlik', label: 'Kabızlık / Dışkılayamama', category: 'Sindirim & Mide', icon: Icons.block_rounded),
    SymptomOption(id: 'istahsizlik', label: 'İştahsızlık (24+ saat)', category: 'Sindirim & Mide', icon: Icons.no_food_rounded),
    SymptomOption(id: 'karin_sisligi', label: 'Karın Şişliği / Sertliği', category: 'Sindirim & Mide', icon: Icons.circle_notifications_rounded),
    // 2. Solunum & Boğaz
    SymptomOption(id: 'oksuruk', label: 'Öksürük / Öğürme', category: 'Solunum & Boğaz', icon: Icons.air_rounded),
    SymptomOption(id: 'hapsirma_burun', label: 'Hapşırma / Burun Akıntısı', category: 'Solunum & Boğaz', icon: Icons.masks_rounded),
    SymptomOption(id: 'nefes_darligi', label: 'Zor / Hızlı Nefes Alma', category: 'Solunum & Boğaz', icon: Icons.monitor_heart_rounded),
    // 3. Göz, Kulak & Ağız
    SymptomOption(id: 'goz_akintisi', label: 'Göz Akıntısı / Kızarıklık', category: 'Göz, Kulak & Ağız', icon: Icons.visibility_rounded),
    SymptomOption(id: 'goz_bulutlanma', label: 'Gözde Bulanıklık / Şişlik', category: 'Göz, Kulak & Ağız', icon: Icons.remove_red_eye_rounded),
    SymptomOption(id: 'kulak_kasima', label: 'Kulak Kaşıma / Kötü Koku', category: 'Göz, Kulak & Ağız', icon: Icons.hearing_rounded),
    SymptomOption(id: 'asiri_salya', label: 'Aşırı Salya / Yutkunma', category: 'Göz, Kulak & Ağız', icon: Icons.bubble_chart_rounded),
    SymptomOption(id: 'agiz_kokusu', label: 'Kötü Ağız Kokusu / Diş Eti', category: 'Göz, Kulak & Ağız', icon: Icons.sentiment_dissatisfied_rounded),
    // 4. Deri, Tüy & Şişlik
    SymptomOption(id: 'kasinti_tuy', label: 'Yoğun Kaşıntı / Tüy Dökme', category: 'Deri, Tüy & Şişlik', icon: Icons.pets_rounded),
    SymptomOption(id: 'deri_yara', label: 'Deride Yara / Kabuk / Kızarıklık', category: 'Deri, Tüy & Şişlik', icon: Icons.healing_rounded),
    SymptomOption(id: 'sislik_kitle', label: 'Yüzde / Vücutta Ani Şişlik', category: 'Deri, Tüy & Şişlik', icon: Icons.coronavirus_rounded),
    // 5. İdrar, Böbrek & Ateş
    SymptomOption(id: 'sik_su_idrar', label: 'Çok Su İçme / Çok İdrar', category: 'İdrar, Böbrek & Ateş', icon: Icons.local_drink_rounded),
    SymptomOption(id: 'idrar_zorluk', label: 'İdrarda Zorlanma / Kan', category: 'İdrar, Böbrek & Ateş', icon: Icons.report_problem_rounded),
    SymptomOption(id: 'ates_titreme', label: 'Yüksek Ateş / Titreme', category: 'İdrar, Böbrek & Ateş', icon: Icons.thermostat_rounded),
    // 6. Hareket, Eklem & Sinir
    SymptomOption(id: 'topallama', label: 'Topallama / Dokununca Ağrı', category: 'Hareket, Eklem & Sinir', icon: Icons.directions_walk_rounded),
    SymptomOption(id: 'halsizlik', label: 'Aşırı Halsizlik / Saklanma', category: 'Hareket, Eklem & Sinir', icon: Icons.bedtime_rounded),
    SymptomOption(id: 'denge_nobet', label: 'Denge Kaybı / Nöbet / Bayılma', category: 'Hareket, Eklem & Sinir', icon: Icons.emergency_rounded),
    // 7. Kuş, Kemirgen & Balık Özel
    SymptomOption(id: 'tuy_kabartma', label: 'Tüy Kabartma / Kafes Dibinde Durma', category: 'Kuş, Kemirgen & Balık Özel', icon: Icons.flutter_dash_rounded),
    SymptomOption(id: 'yanak_sismesi', label: 'Yanak / Çene Şişliği (Kemirgen)', category: 'Kuş, Kemirgen & Balık Özel', icon: Icons.face_retouching_natural_rounded),
    SymptomOption(id: 'beyaz_benek', label: 'Beyaz Benek / Yüzgeç Erimesi (Balık)', category: 'Kuş, Kemirgen & Balık Özel', icon: Icons.water_rounded),
    SymptomOption(id: 'su_yuzeyi', label: 'Su Yüzeyinde Nefes / Ters Yüzme', category: 'Kuş, Kemirgen & Balık Özel', icon: Icons.waves_rounded),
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
      symptomIds: ['halsizlik', 'nefes_darligi', 'ishal', 'istahsizlik', 'hapsirma_burun', 'tuy_kabartma'],
      petTypes: ['Kuş'],
      summary: 'Kuşlar hastalıkları son ana kadar gizler. Tüyleri kabartıp kafes dibinde durma ve kuyruk sekmesi acil veteriner gerektirir.',
      whatToDo: [
        'Kafesi hemen ılık, cereyansız ve sessiz bir ortama alın (26-28°C idealdir).',
        'Kanatlı uzmanlığı olan bir veteriner kliniğine vakit kaybetmeden ulaşın.',
      ],
      neverDo: 'Rüzgarlı/soğuk odada bırakmayın ve antibiyotikli suları rastgele kullanmayın.',
    ),
    DiseaseConditionMatch(
      id: 'alerjik_sok',
      title: 'Akut Alerjik Reaksiyon / Arı Sokması / Yüz Şişmesi',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['sislik_kitle', 'nefes_darligi', 'kasinti_tuy', 'kusma', 'halsizlik'],
      petTypes: ['Köpek', 'Kedi'],
      summary: 'Böcek/arı sokması, yeni mama veya aşı sonrası yüzde, göz çevresinde ya da dudaklarda ani şişme nefes borusunu tıkayabilecek alerjik şok (anafilaksi) riskidir.',
      whatToDo: [
        'Nefes darlığı veya hızla artan yüz şişmesi varsa hemen acil veterinere gidin (antihistaminik/kortizon iğnesi gerekebilir).',
        'Arı iğnesi görünüyorsa cımbızla değil kart kenarıyla sıyırarak çıkarın ve şişliğe soğuk kompres yapın.',
      ],
      neverDo: 'İnsan alerji ilaçlarını doz hesaplamadan vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'goz_hastaliklari',
      title: 'Göz Enfeksiyonu, Kornea Yarası veya Göz Tansiyonu (Glokom)',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['goz_akintisi', 'goz_bulutlanma', 'halsizlik'],
      summary: 'Gözde mavimsi/beyaz bulanıklık, gözü kısma, sarı-yeşil akıntı veya göz küresinde büyüme körlüğe yol açabilen ciddi göz rahatsızlıkları olabilir.',
      whatToDo: [
        '24 saat içinde veteriner göz muayenesi yaptırın (kornea çizikleri hızla derinleşir).',
        'Ilık kaynatılmış-soğutulmuş su veya serum fizyolojik ile göz çevresini temiz gazlı bezle silin.',
      ],
      neverDo: 'Eczaneden kendi başınıza kortizonlu insan göz damlası damlatmayın (kornea yarası varsa gözü deler).',
    ),
    DiseaseConditionMatch(
      id: 'kalp_solunum',
      title: 'Kalp Yetmezliği / Akciğer Ödemi / Kalp Kurdu Riski',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['oksuruk', 'nefes_darligi', 'halsizlik', 'denge_nobet', 'karin_sisligi'],
      petTypes: ['Köpek', 'Kedi'],
      summary: 'Özellikle gece artan öksürük, efor sonrası çabuk yorulma, dil/diş etlerinde morarma veya bayılma kalp-akciğer hastalığı işaretidir.',
      whatToDo: [
        'Hayvanı tamamen dinlendirin, kesinlikle koşturmayın ve heyecanlandırmayın.',
        'Veterinerde EKO / akciğer röntgeni çektirin; nefes darlığı varsa acile gidin.',
      ],
      neverDo: 'Sıcak havada yürüyüşe zorlamayın ve tuzlu yiyecekler vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'kan_paraziti',
      title: 'Kene / Pire Kaynaklı Kan Paraziti (Babesia / Ehrlichia)',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['ates_titreme', 'halsizlik', 'istahsizlik', 'idrar_zorluk', 'topallama'],
      petTypes: ['Köpek', 'Kedi'],
      summary: 'Kene ısırması sonrası yüksek ateş, iştahsızlık, soluk diş etleri ve koyu/çay rengi idrar kan paraziti belirtisidir.',
      whatToDo: [
        'Aynı gün veterinerde tam kan sayımı ve hızlı parazit testi yaptırın.',
        'Üzerinde kene varsa döndürmeden cımbızla deriye en yakın yerden dik çekin.',
      ],
      neverDo: 'Kenenin üzerine kolonya, yağ veya alkol dökmeyin (kusup daha çok mikrop bulaştırır).',
    ),
    DiseaseConditionMatch(
      id: 'kabizlik_megakolon',
      title: 'Kabızlık / Tüy Yumağı veya Bağırsak Tembelliği',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kabizlik', 'karin_sisligi', 'istahsizlik', 'kusma'],
      petTypes: ['Kedi', 'Köpek'],
      summary: '48 saatten uzun süredir dışkılayamama, ıkınma veya çok sert küçük dışkı çıkarmaya çalışma bağırsak tıkanması/kabızlık işaretidir.',
      whatToDo: [
        'Su tüketimini artırın, yaş mama veya 1 tatlı kaşığı haşlanmış balkabağı püresi deneyin.',
        '48 saati geçtiyse veya kusma eşlik ediyorsa mutlaka veterinere gidin.',
      ],
      neverDo: 'İnsan müshil ilaçları vermeyin ve zeytinyağını zorla şırıngayla içirmeyin (akciğere kaçabilir).',
    ),
    DiseaseConditionMatch(
      id: 'sicak_carpmasi',
      title: 'Sıcak Çarpması (Hipertermi)',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['ates_titreme', 'nefes_darligi', 'asiri_salya', 'denge_nobet', 'kusma', 'halsizlik'],
      summary: 'Sıcak havada, güneş altında veya kapalı arabada kalma sonrası aşırı hızlı soluma, koyu kırmızı dil, salya ve bayılma ölümcül sıcak çarpmasıdır.',
      whatToDo: [
        'Hemen gölge/serin ortama alın ve patilerine, karnına, kasıklarına ODA SICAKLIĞINDA nemli havlu koyun.',
        'Bilinci açıksa azar azar serin (buzlu değil) su içirin ve acilen veterinere götürün.',
      ],
      neverDo: 'Üzerine buzlu veya çok soğuk su dökmeyin (damarlar büzüşür, iç ısı dışarı çıkamaz ve şoka girer).',
    ),
    DiseaseConditionMatch(
      id: 'kus_kursak_mantari',
      title: 'Kuşlarda Kursak Mantarı / Sindirim Enfeksiyonu',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kusma', 'ishal', 'istahsizlik', 'tuy_kabartma', 'asiri_salya'],
      petTypes: ['Kuş'],
      summary: 'Kafayı sallayarak salyalı yem çıkarma, ekşi koku, yeşil/sulu dışkı ve kabarma kursak mantarı (Candida) veya bakteriyel enfeksiyon belirtisidir.',
      whatToDo: [
        'Yemliği temizleyip taze yem verin, şekerli/ballı krakerleri kafesten çıkarın.',
        'Kanatlı veterinerinden uygun antifungal/probiyotik tedavisi alın.',
      ],
      neverDo: 'Kuşa ekmek, sütlü/şekerli yiyecekler vermeyin.',
    ),
    DiseaseConditionMatch(
      id: 'kus_yumurta_tikanmasi',
      title: 'Dişi Kuşlarda Yumurta Tıkanması Riski',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['tuy_kabartma', 'halsizlik', 'karin_sisligi', 'nefes_darligi', 'kabizlik'],
      petTypes: ['Kuş'],
      summary: 'Dişi kuşun kafes tabanında kanatlarını açıp bacaklarını ayırarak ıkınması, karın bölgesinde şişlik ve dışkı yapamaması hayati acil durumdur.',
      whatToDo: [
        'Kafesi sıcak (28-30°C) ve nemli bir ortama alın.',
        'Çok nazik tutun (yumurta içeride kırılırsa ölümcüldür) ve acilen kanatlı veterinerine ulaştırın.',
      ],
      neverDo: 'Karna bastırıp yumurtayı elinizle çıkarmaya çalışmayın!',
    ),
    DiseaseConditionMatch(
      id: 'kus_tuy_yolma',
      title: 'Kuşlarda Tüy Yolma, Gaga Mantarı veya Parazit',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['kasinti_tuy', 'deri_yara', 'tuy_kabartma'],
      petTypes: ['Kuş'],
      summary: 'Gaga kenarında süngerimsi beyaz kabuklanma (Scaly Face mantarı), kırmızı bitler veya stres kaynaklı göğüs tüylerini yolma davranışıdır.',
      whatToDo: [
        'Kafesi ve tünekleri sıcak suyla dezenfekte edin.',
        'Veterinerin vereceği parazit damlası veya mantar kremi ile hızla düzelir.',
      ],
      neverDo: 'Tünek ve kafese tarım ilacı veya sinek spreyi sıkmayın.',
    ),
    DiseaseConditionMatch(
      id: 'tavsan_gi_stasis',
      title: 'Tavşan Bağırsak Durması (GI Stasis) – 12 Saat Kuralı',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['istahsizlik', 'kabizlik', 'karin_sisligi', 'halsizlik'],
      petTypes: ['Tavşan'],
      summary: 'Tavşanların sindirim sistemi hiç durmamalıdır. 12 saatten fazla yememesi ve dışkı çıkarmaması ölümcül bağırsak durması (GI Stasis) işaretidir.',
      whatToDo: [
        'Vakit kaybetmeden egzotik/tavşan tecrübeli acil veterinere gidin.',
        'Önüne taze çayır otu ve ıslak yeşillik koyun, sakin bir köşede sıcak tutun.',
      ],
      neverDo: 'Gaz var mı diye karnını sertçe sıkmayın ve bekleyip geçer demeyin.',
    ),
    DiseaseConditionMatch(
      id: 'tavsan_dis_uzamasi',
      title: 'Tavşanlarda Diş Uzaması & Salya / Yanak Yarası',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['asiri_salya', 'istahsizlik', 'yanak_sismesi', 'goz_akintisi'],
      petTypes: ['Tavşan'],
      summary: 'Tavşanların dişleri ömür boyu uzar. Saman az yendiğinde arka dişler uzayıp yanak/dil yarası ve çene altında apse yapar.',
      whatToDo: [
        'Veterinerde diş törpüleme muayenesi yaptırın.',
        'Beslenmesinin %80’ini taze kuru çayır otu (Timothy) olarak düzenleyin.',
      ],
      neverDo: 'Evde tırnak makasıyla tavşan dişi kesmeye çalışmayın (kökü çatlatır).',
    ),
    DiseaseConditionMatch(
      id: 'hamster_wet_tail',
      title: 'Hamsterlarda Islak Kuyruk (Wet Tail) Hastalığı',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['ishal', 'halsizlik', 'istahsizlik', 'ates_titreme'],
      petTypes: ['Hamster'],
      summary: 'Kuyruk çevresinin ıslak/kirli olması, kambur duruş ve sulu ishal stres kaynaklı ölümcül bakteriyel enfeksiyondur (24-48 saatte hayati risk taşır).',
      whatToDo: [
        'Acilen egzotik hayvan veterinerine gidip antibiyotik ve sıvı desteği alın.',
        'Kafesi tamamen temizleyin, taze su ve kuru yem verip sıcak tutun.',
      ],
      neverDo: 'Sulu sebze/meyve vermeye devam etmeyin ve diğer hamsterlarla aynı kafeste tutmayın.',
    ),
    DiseaseConditionMatch(
      id: 'hamster_yanak_kesesi',
      title: 'Hamster Yanak Kesesi Tıkanıklığı / Diş Apsesi',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['yanak_sismesi', 'istahsizlik', 'asiri_salya', 'sislik_kitle'],
      petTypes: ['Hamster'],
      summary: 'Yanak kesesinin günlerce şiş kalması yapışkan yiyecek (bal/çikolata) sıkışmasından veya keskin tohum batıp iltihaplanmasından kaynaklanır.',
      whatToDo: [
        'Yanak kesesinin 24 saat içinde boşalıp boşalmadığını gözlemleyin; boşalmazsa veterinere gidin.',
        'Kafesteki yapışkan/yumuşak ödülleri kaldırın.',
      ],
      neverDo: 'Şiş yanağı parmağınızla sıkarak boşaltmaya çalışmayın (kese ters dönebilir veya yırtılabilir).',
    ),
    DiseaseConditionMatch(
      id: 'balik_beyaz_benek',
      title: 'Balıklarda Beyaz Benek (Ich), Mantar veya Yüzgeç Erimesi',
      urgency: 'KONTROL',
      urgencyColor: Color(0xFFE67E22),
      symptomIds: ['beyaz_benek', 'deri_yara', 'kasinti_tuy', 'halsizlik'],
      petTypes: ['Balık'],
      summary: 'Vücutta tuz tanesi gibi beyaz noktalar (Ich paraziti), pamuksu beyaz küf veya yüzgeç uçlarında erime/kızarma su stresi ve parazit işaretidir.',
      whatToDo: [
        'Akvaryum suyu kalitesini kontrol edip %25-30 dinlenmiş su değişimi yapın.',
        'Su ısısını 1-2°C kademeli yükseltin ve akvaryum için uygun metilen mavisi / beyaz benek ilacı kullanın (karbon filtreyi çıkararak).',
      ],
      neverDo: 'Klorlu musluk suyunu doğrudan akvaryuma dökmeyin ve tuzlu/sabunlu suyla temas ettirmeyin.',
    ),
    DiseaseConditionMatch(
      id: 'balik_su_kalitesi',
      title: 'Akvaryumda Oksijen Azlığı, Amonyak Zehirlenmesi veya Yüzme Kesesi',
      urgency: 'ACİL',
      urgencyColor: Color(0xFFD32F2F),
      symptomIds: ['su_yuzeyi', 'nefes_darligi', 'denge_nobet', 'karin_sisligi', 'halsizlik'],
      petTypes: ['Balık'],
      summary: 'Balıkların su yüzeyinde hava almaya çalışması oksijen/amonyak krizini; yan veya ters yüzmesi ise yüzme kesesi iltihabını/kabızlığı gösterir.',
      whatToDo: [
        'Hava motoru ve filtre akışını hemen artırın; %30 dinlenmiş su değişimi yapın.',
        'Ters/yan yüzme varsa yemlemeyi 2 gün durdurup ardından haşlanmış kabuksuz bezelye verin.',
      ],
      neverDo: 'Suyu %100 birden değiştirmeyin (balığı şoka sokar) ve aşırı yem atmaya devam etmeyin.',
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
        continue; // Seçili hayvan türüyle ilgisiz tür-özel hastalıkları gösterme
      }
      final hitCount = c.symptomIds.where((id) => selectedIds.contains(id)).length;
      if (hitCount > 0) {
        final bonus = (c.petTypes.contains(petType)) ? 2 : 0;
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
          {
            'topic': 'Deri & Tüy',
            'title': 'Kulak Uyuzu ve Kafayı Yana Eğme',
            'desc': 'Kulak içinde kalın kahverengi kabuklanma ve kafayı yana eğme (Head Tilt) kulak paraziti veya iç kulak iltihabı belirtisidir.',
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
          {
            'topic': 'Sindirim',
            'title': 'Yanak Kesesi Tıkanması',
            'desc': 'Yanağındaki şişlik 24 saat içinde inmiyorsa yapışkan gıda sıkışmış veya yara oluşmuş olabilir; sıkmadan veterinere gösterin.',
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
          {
            'topic': 'Sindirim',
            'title': 'Yüzme Kesesi & Ters Yüzme Sorunu',
            'desc': 'Balık yan veya ters yüzüyorsa aşırı yemlemeden kaynaklı kabızlık olabilir. 2 gün aç bırakıp haşlanmış kabuksuz bezelye verin.',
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
