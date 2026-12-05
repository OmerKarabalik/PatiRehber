import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/global_state.dart';
import '../../theme/app_theme.dart';
import '../../localization/app_language.dart';
import '../../services/ad_service.dart';
import '../../widgets/responsive_center.dart';
import '../../widgets/page_guide_button.dart';

class BehaviorDashboardScreen extends StatefulWidget {
  @override
  _BehaviorDashboardScreenState createState() => _BehaviorDashboardScreenState();
}

class _BehaviorDashboardScreenState extends State<BehaviorDashboardScreen> {
  int _selectedPetIndex = 0;
  String _activeCategoryTab = 'Seçili Dost';
  String _activeTopicTab = 'Tümü';

  final List<String> _topics = [
    'Tümü',
    'İletişim',
    'Alışkanlık',
    'Stres & Korku',
    'Tuvalet & Düzen',
    'Sağlık & Uyarı',
  ];

  final Map<String, List<Map<String, String>>> _behaviorGuides = {
    'Köpek': [
      {
        'title': 'Aşırı Havlama Sorunu',
        'desc': 'Havlama köpeğin konuşma şeklidir. Neden havladığını anlayıp sustuğu anı ödüllendirerek sakinliği öğretebilirsiniz.',
        'steps': '1. Sıkılmaktan havlıyorsa yürüyüş ve zeka oyunlarını artırın.\n2. Kapı/pencere sesiyle havlıyorsa dikkatini "Gel / Otur" komutuyla dağıtın.\n3. Sustuğu ilk 2 saniyede ödül verip "Sessiz" deyin.',
        'never': 'Üzerine bağırmayın; köpek sizin de onunla birlikte havladığınızı sanır ve daha çok havlar.',
        'icon': 'front_hand_rounded',
        'color': '0xFFE74C3C',
        'category': 'İletişim',
      },
      {
        'title': 'Eşyaları Kemirme',
        'desc': 'Yavrularda diş kaşıntısı, yetişkinlerde ise stres veya enerji fazlalığı kemirmeye yol açar.',
        'steps': '1. Yanlış eşyayı ağzından sakince alıp hemen kendi kemirme oyuncağını verin.\n2. Kendi oyuncağını kemirdiği an coşkuyla övün.\n3. Ayakkabı ve kabloları ilk aylarda erişilmez tutun.',
        'never': 'Eski ayakkabılarınızı oyuncak diye vermeyin; köpek eski-yeni ayakkabıyı ayırt edemez.',
        'icon': 'pets',
        'color': '0xFFF39C12',
        'category': 'Alışkanlık',
      },
      {
        'title': 'Ayrılık Kaygısı (Evde Yalnız Kalamama)',
        'desc': 'Siz evden çıkarken ağlama, kapıyı tırmalama veya eşyalara zarar verme yalnız kalma korkusundan kaynaklanır.',
        'steps': '1. Evden çıkmadan 15 dk önce vedalaşma/sevme seremonisi yapmayın.\n2. Çıkarken içine ödül gizlenmiş Kong/zeka oyuncağı bırakın.\n3. Önce 5 dakika, sonra 15 dakika yalnız bırakarak kademeli alıştırın.',
        'never': 'Eve döndüğünüzde eşyayı dağıtmışsa sonradan kızmayın; geçmişte yaptığı hatayı o anla bağlayamaz.',
        'icon': 'shield',
        'color': '0xFF3498DB',
        'category': 'Stres & Korku',
      },
      {
        'title': 'Yabancılara Agresyon & Havlayarak Tepki',
        'desc': 'Bilinmeyenden veya korkudan kaynaklı savunma davranışıdır. Sabırlı ve pozitif tanıştırma ister.',
        'steps': '1. Kalabalığa zorlamayın; mesafeyi koruyun.\n2. Yabancıyı gördüğü anda havlamadan önce ödül maması verin ("Yabancı = Güzel şey" algısı).\n3. Yabancı kişiden köpeğe direkt el uzatmamasını rica edin.',
        'never': 'Tasmayı sertçe çekip korktuğu şeyin üzerine zorla götürmeyin.',
        'icon': 'shield',
        'color': '0xFF3498DB',
        'category': 'Stres & Korku',
      },
      {
        'title': 'Üstüne Atlama',
        'desc': 'Sevgi gösterisi için atlar; ilgi görmek istediğinde bu davranışı tekrarlar.',
        'steps': '1. Üstünüze atladığı an arkanızı dönüp kollarınızı bağlayın, göz teması kurmayın.\n2. Dört patisi de yere bastığı saniye dönüp sevin ve ödüllendirin.',
        'never': 'Atlarken dizinizle itmeyin veya ellerinizle sevmeyin; bunu oyun ve ödül sanır.',
        'icon': 'front_hand_rounded',
        'color': '0xFF9B59B6',
        'category': 'Alışkanlık',
      },
    ],
    'Kedi': [
      {
        'title': 'Eşyaları & Koltuğu Tırmalama',
        'desc': 'Kediler eski tırnak kabuğunu atmak, gerinmek ve bölgesini işaretlemek için tırmalamak zorundadır.',
        'steps': '1. Tırmaladığı koltuk köşesinin tam önüne dikey tırmalama direği koyun.\n2. Direğe kedi nanesi (catnip) sürün veya olta oyuncakla direğe tırmanmasını sağlayın.\n3. Koltuğu geçici olarak çift taraflı bant veya örtüyle kapatın.',
        'never': 'Kedinin patisini zorla direğe sürtmeyin veya tırnaklarını söktürmeyin.',
        'icon': 'front_hand_rounded',
        'color': '0xFF9B59B6',
        'category': 'Alışkanlık',
      },
      {
        'title': 'Oyun Sırasında El/Ayak Isırma',
        'desc': 'Özellikle yavru kedilerde avcılık içgüdüsüyle elleri ve ayakları oyuncak sanma davranışıdır.',
        'steps': '1. Isırdığı an elinizi tamamen hareketsiz bırakın ve yüksek sesle "Ah!" deyin.\n2. Dikkati dağıldığında hemen önüne peluş veya olta oyuncak uzatın.\n3. Avcılık enerjisini günde 2 kez 15 dakikalık olta oyunlarıyla atın.',
        'never': 'Çıplak elinizle kediyi güreştirip oyun oynamayın.',
        'icon': 'pets',
        'color': '0xFFE74C3C',
        'category': 'Alışkanlık',
      },
      {
        'title': 'Gece Enerjisi (Zoomies)',
        'desc': 'Kediler alacakaranlık avcısıdır; gündüz uyuyup gece koşturmaları doğal biyolojik saatleridir.',
        'steps': '1. Uyumadan 30 dk önce olta oyuncakla 15-20 dakika yorun (Avlanma).\n2. Oyunun hemen ardından ana yaş/kuru mama öğününü verin (Yeme).\n3. Karnı doyan kedi kendini temizleyip sabaha kadar uyur.',
        'never': 'Gece miyavladığında kalkıp mama vermeyin; bunu alışkanlığa çevirir.',
        'icon': 'nightlight_round',
        'color': '0xFF34495E',
        'category': 'Tuvalet & Düzen',
      },
      {
        'title': 'Kum Kabı Dışı Tuvalet',
        'desc': 'Kuma gitmiyorsa kum kirlidir, yeri gürültülüdür veya idrar yolu enfeksiyonu vardır.',
        'steps': '1. Kumu günde 1-2 kez temizleyin; çamaşır makinesi gibi gürültülü yerlerden uzaklaştırın.\n2. Evde kedi sayısı + 1 kadar kum kabı bulundurun.\n3. Sürekli devam ederse idrar yolu enfeksiyonu için veterinere gidin.',
        'never': 'Kedinin burnunu yaptığı yere sokmayın; bu sadece korku ve saklanma yaratır.',
        'icon': 'cleaning_services',
        'color': '0xFF16A085',
        'category': 'Tuvalet & Düzen',
      },
    ],
    'Kuş': [
      {
        'title': 'Kafes İçinde Çırpınma (Gece Korkusu)',
        'desc': 'Ani hareketler, yüksek ses veya zifiri karanlık kuşlarda panik yaratır.',
        'steps': '1. Kafesin bir kenarını mutlaka duvara yaslayın (arkadan tehdit hissetmesin).\n2. Geceleri kafesi ince, hava alan bir örtüyle yarım örtün; odada çok hafif bir gece lambası bırakın.',
        'never': 'Karanlıkta aniden kafese elinizi sokmayın.',
        'icon': 'pets',
        'color': '0xFFE74C3C',
        'category': 'Stres & Korku',
      },
      {
        'title': 'Sürekli Çığlık Atma',
        'desc': 'İlgi çekmek veya kafesten çıkmak için bağırır.',
        'steps': '1. Bağırdığı anda odaya girmeyin ve konuşmayın.\n2. 5 saniye sessizleştiği anda yanına gidip ödül (dal darı) verin.',
        'never': 'Susması için kafese vurmayın veya üzerine bağırmayın.',
        'icon': 'front_hand_rounded',
        'color': '0xFF3498DB',
        'category': 'İletişim',
      },
      {
        'title': 'Ele Alıştırma & Isırma',
        'desc': 'Güven duymadığı ele karşı gagasını savunma amaçlı kullanır.',
        'steps': '1. İlk 1 hafta elinizi kafese sokmadan dışarıdan yumuşak sesle konuşun.\n2. Parmak yerine elinizin üzerinde dal darı tutarak kendi gelmesini bekleyin.',
        'never': 'Kafes içinde kovalayıp avuçlayarak tutmayın.',
        'icon': 'pets',
        'color': '0xFF2ECC71',
        'category': 'Alışkanlık',
      },
    ],
    'Tavşan': [
      {
        'title': 'Ayak Vurma (Thumping)',
        'desc': 'Arka ayağını sertçe yere vurması tehlike hissettiğini veya bir şeye çok kızdığını gösterir.',
        'steps': '1. Ortamdaki yüksek sesi veya yabancı kokuyu azaltın.\n2. Saklanma kutusuna geçmesine izin verin ve sakinleşmesini bekleyin.',
        'never': 'Korktuğunda kucağınıza alıp sıkmayın.',
        'icon': 'pets',
        'color': '0xFFE74C3C',
        'category': 'İletişim',
      },
      {
        'title': 'Kablo & Halı Kemirme',
        'desc': 'Dişleri ömür boyu uzadığı için kemirmek zorundadır.',
        'steps': '1. Tüm elektrik kablolarını kablo koruyucu spiral boruya alın.\n2. Önüne elma ağacı dalı, hasır mat ve bol kuru ot koyun.',
        'never': 'Kabloları açıkta bırakmayın; elektrik çarpması hayati risktir.',
        'icon': 'pets',
        'color': '0xFFF39C12',
        'category': 'Alışkanlık',
      },
      {
        'title': 'Mutluluk Zıplaması (Binky)',
        'desc': 'Havaya sıçrayıp gövdesini kıvırması aşırı mutlu ve güvende olduğunu gösterir.',
        'steps': '1. Kaymayan halı/kilim üzerinde koşabileceği güvenli alan açın.\n2. Bu hareket tamamen normal ve harika bir mutluluk işaretidir.',
        'never': 'Kaygan parkede koşturmayın (eklem sakatlanması olabilir).',
        'icon': 'sentiment_very_satisfied_rounded',
        'color': '0xFF2ECC71',
        'category': 'İletişim',
      },
    ],
    'Hamster': [
      {
        'title': 'Kafes Tellerini Kemirme',
        'desc': 'Kafesi çok küçük olduğunda veya sıkıldığında stres kaynaklı telleri kemirir.',
        'steps': '1. En az 80x50 cm tabanlı kafes ve en az 15 cm kalınlıkta talaş/yataklık sağlayın.\n2. Diş törpüsü için kemirme ahşabı ve koşu çarkı (en az 20-28 cm) ekleyin.',
        'never': 'Küçük plastik silindir tekerlekler kullanmayın (omurgayı büker).',
        'icon': 'pets',
        'color': '0xFFF39C12',
        'category': 'Stres & Korku',
      },
      {
        'title': 'Gündüz Uyandırılınca Isırma',
        'desc': 'Hamsterlar gececil canlılardır. Gündüz derin uykudayken uyandırılmak korku ve ısırma yaratır.',
        'steps': '1. Sadece akşam uyanıp dışarı çıktığında elinize ödül koyarak yaklaşın.\n2. Yuvasını temizlemeniz gerektiğinde uyanık olduğu akşam saatini bekleyin.',
        'never': 'Gündüz uyurken yuvasını bozup zorla uyandırmayın.',
        'icon': 'nightlight_round',
        'color': '0xFF34495E',
        'category': 'Tuvalet & Düzen',
      },
    ],
    'Balık': [
      {
        'title': 'Su Yüzeyinde Hava Alma',
        'desc': 'Sudaki oksijen bitmiş veya amonyak/nitrit zehirlenmesi başlamıştır.',
        'steps': '1. Hava motoru ve filtrenin çalıştığından emin olun.\n2. Derhal dinlenmiş, aynı ısıdaki suyla %30 kısmi su değişimi yapın.',
        'never': 'Akvaryum suyunu bir anda %100 değiştirmeyin; yararlı bakterileri öldürürsünüz.',
        'icon': 'water_rounded',
        'color': '0xFFE74C3C',
        'category': 'Sağlık & Uyarı',
      },
      {
        'title': 'Akvaryum Dibinde Hareketsizlik',
        'desc': 'Su soğumuş olabilir veya su kalitesi bozulmuştur.',
        'steps': '1. Isıtıcıyı kontrol edin (tropikal balıklar için genelde 24-26°C).\n2. Yemlemeyi 1 gün durdurup filtreyi temizleyin (akvaryum suyuyla).',
        'never': 'Filtre süngerini musluk suyuyla/sabunla yıkamayın.',
        'icon': 'thermostat_rounded',
        'color': '0xFF3498DB',
        'category': 'Sağlık & Uyarı',
      },
    ],
    'Diğer': [
      {
        'title': 'Yeni Eve Alışma',
        'desc': 'İlk günler karanlık ve sessiz yerlere saklanmak isterler.',
        'steps': '1. İlk 3 gün dokunmadan sadece suyunu ve yemini tazeleyin.\n2. Yanında sakin ses tonuyla konuşarak varlığınıza alışmasını bekleyin.',
        'never': 'Saklandığı yerden zorla çekip çıkarmayın.',
        'icon': 'shield',
        'color': '0xFF95A5A6',
        'category': 'Stres & Korku',
      },
    ]
  };

  void _showAddPetModal() {
    final appLang = AppLanguage.of(context);
    final nameController = TextEditingController();
    String petType = 'Köpek';
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
              title: Text(appLang.translate('add_pet_title'), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nameController, decoration: InputDecoration(labelText: appLang.translate('pet_name'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: petType,
                    items: ['Köpek', 'Kedi', 'Kuş', 'Tavşan', 'Hamster', 'Balık', 'Diğer'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                    onChanged: (val) => setDialogState(() => petType = val!),
                    decoration: InputDecoration(labelText: appLang.translate('pet_type_label'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r))),
                  ),
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: Text(appLang.translate('cancel'))),
                ElevatedButton(
                  onPressed: () {
                    if (nameController.text.trim().isNotEmpty) {
                      setState(() {
                        GlobalState.addNewPet(nameController.text.trim(), petType);
                        _selectedPetIndex = GlobalState.pets.length - 1;
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: Text(appLang.translate('add')),
                ),
              ],
            );
          }
        );
      }
    );
  }

  void _showActionModal({Map<String, dynamic>? issue, int? index}) {
    final appLang = AppLanguage.of(context, listen: false);
    final titleController = TextEditingController(text: issue != null ? appLang.translateDynamic(issue['title']?.toString() ?? '') : '');
    final dateController = TextEditingController(text: issue != null ? appLang.translateDate(issue['date']?.toString() ?? '') : appLang.translate('today'));
    final notesController = TextEditingController(text: issue != null ? appLang.translateDynamic(issue['notes']?.toString() ?? '') : '');
    String severity = issue != null ? (issue['severity']?.toString() ?? 'Hafif') : 'Hafif';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24.r))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 24, left: 24, right: 24, top: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          issue != null ? appLang.translate('edit_behavior') : appLang.translate('new_behavior'),
                          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                        ),
                        if (issue != null && index != null)
                          IconButton(
                            tooltip: appLang.translate('delete'),
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 24),
                            onPressed: () {
                              final petName = GlobalState.pets[_selectedPetIndex]['name'];
                              setState(() {
                                if (GlobalState.behaviorIssues[petName] != null && index < GlobalState.behaviorIssues[petName]!.length) {
                                  GlobalState.behaviorIssues[petName]!.removeAt(index);
                                }
                              });
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(appLang.translate('delete'))),
                              );
                            },
                          ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    TextField(controller: titleController, decoration: InputDecoration(labelText: appLang.translate('behavior_name_hint'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 12.h),
                    TextField(controller: dateController, decoration: InputDecoration(labelText: appLang.translate('noticed_date_hint'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 12.h),
                    TextField(controller: notesController, maxLines: 3, decoration: InputDecoration(labelText: appLang.translate('behavior_details_hint'), alignLabelWithHint: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 16.h),
                    Text(appLang.translate('severity_frequency'), style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                    SizedBox(height: 8.h),
                    Wrap(
                      spacing: 8,
                      children: ['Hafif', 'Orta', 'Şiddetli'].map((s) {
                        bool isSelected = severity == s;
                        Color color = s == 'Hafif' ? const Color(0xFF27AE60) : s == 'Orta' ? const Color(0xFFF39C12) : const Color(0xFFE74C3C);
                        return ChoiceChip(
                          label: Text(s == 'Hafif' ? appLang.translate('severity_mild') : s == 'Orta' ? appLang.translate('severity_moderate') : appLang.translate('severity_high'), style: TextStyle(color: isSelected ? Colors.white : color)),
                          selected: isSelected,
                          selectedColor: color,
                          onSelected: (selected) {
                            if (selected) setModalState(() => severity = s);
                          },
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: ElevatedButton(
                        onPressed: () {
                          final title = titleController.text.trim();
                          final date = dateController.text.trim();
                          final notes = notesController.text.trim();
                          if (title.isNotEmpty) {
                            setState(() {
                              Color c = severity == 'Hafif' ? const Color(0xFF27AE60) : severity == 'Orta' ? const Color(0xFFF39C12) : const Color(0xFFE74C3C);
                              final petName = GlobalState.pets[_selectedPetIndex]['name'];
                              GlobalState.behaviorIssues.putIfAbsent(petName, () => []);
                              if (index != null && index < GlobalState.behaviorIssues[petName]!.length) {
                                GlobalState.behaviorIssues[petName]![index] = {'title': title, 'date': date, 'severity': severity, 'notes': notes, 'color': c};
                              } else {
                                GlobalState.behaviorIssues[petName]!.add({'title': title, 'date': date, 'severity': severity, 'notes': notes, 'color': c});
                              }
                            });
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A085), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))),
                        child: Text(appLang.translate('save'), style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    )
                  ],
                ),
              ),
            );
          }
        );
      },
    );
  }

  void _showGuideDetailModal(Map<String, String> guide) {
    final appLang = AppLanguage.of(context, listen: false);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(width: 40.w, height: 5.h, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10.r))),
              ),
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(color: const Color(0xFF16A085).withOpacity(0.12), borderRadius: BorderRadius.circular(8.r)),
                child: Text(appLang.translateDynamic(guide['category'] ?? 'Davranış'), style: TextStyle(color: const Color(0xFF16A085), fontWeight: FontWeight.bold, fontSize: 11.sp)),
              ),
              SizedBox(height: 10.h),
              Text(appLang.translateBehaviorTitle(guide['title'] ?? ''), style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
              SizedBox(height: 12.h),
              Text(appLang.translateBehaviorDesc(guide['title'] ?? '', guide['desc'] ?? ''), style: TextStyle(fontSize: 13.5.sp, color: Colors.grey.shade800, height: 1.5)),
              if ((guide['steps'] ?? '').isNotEmpty) ...[
                SizedBox(height: 14.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F8F5),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: const Color(0xFF16A085).withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appLang.translateDynamic('Adım Adım Ne Yapmalısınız?'),
                        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold, color: const Color(0xFF0E6251)),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        appLang.translateDynamic(guide['steps']!),
                        style: TextStyle(fontSize: 12.5.sp, color: AppTheme.textDark, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
              if ((guide['never'] ?? '').isNotEmpty) ...[
                SizedBox(height: 10.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    '⚠️ ${appLang.translateDynamic('Asla Yapmayın:')} ${appLang.translateDynamic(guide['never']!)}',
                    style: TextStyle(fontSize: 12.sp, color: Colors.red.shade900, fontWeight: FontWeight.w600, height: 1.4),
                  ),
                ),
              ],
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A085), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r))),
                  child: Text(appLang.translateDynamic('Anladım, Teşekkürler!'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedPetIndex >= GlobalState.pets.length) {
      _selectedPetIndex = 0;
    }
    final pet = GlobalState.pets.isNotEmpty ? GlobalState.pets[_selectedPetIndex] : {'name': 'Max', 'type': 'Köpek'};
    final petName = pet['name'] ?? 'Max';
    final petType = pet['type'] ?? 'Köpek';

    final issues = GlobalState.behaviorIssues[petName] ?? [];

    String guideKey = petType;
    if (_activeCategoryTab != 'Seçili Dost') {
      guideKey = _activeCategoryTab;
    }
    final allGuides = _behaviorGuides[guideKey] ?? _behaviorGuides['Diğer'] ?? [];
    final guides = _activeTopicTab == 'Tümü'
        ? allGuides
        : allGuides.where((g) => g['category'] == _activeTopicTab).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      bottomNavigationBar: const SafeArea(top: false, child: PatiBannerAdWidget()),
      body: SafeArea(
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 16.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: 20.h),
              _buildTitleCard(),
              SizedBox(height: 16.h),
              _buildPetSelector(),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${AppLanguage.of(context).translate('behavior_tracking_title')} ($petName)',
                        style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ElevatedButton.icon(
                    onPressed: () => _showActionModal(),
                    icon: const Icon(Icons.add, color: Colors.white, size: 16),
                    label: Text(
                      AppLanguage.of(context).translate('add_record_btn').replaceAll('+ ', '').replaceAll('+', '').trim(),
                      style: TextStyle(color: Colors.white, fontSize: 13.sp, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF16A085),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                      minimumSize: Size.zero,
                    ),
                  )
                ],
              ),
              SizedBox(height: 14.h),
              if (issues.isEmpty)
                Center(child: Padding(padding: const EdgeInsets.all(16), child: Text(AppLanguage.of(context).translateDynamic("Kayıtlı bir davranış sorunu bulunmuyor."), style: const TextStyle(color: Colors.grey))))
              else
                ...issues.asMap().entries.map((entry) => Padding(
                  padding: EdgeInsets.only(bottom: 12.0.h),
                  child: _buildIssueCard(entry.value, entry.key),
                )),
              SizedBox(height: 24.h),
              Text(AppLanguage.of(context).translate('behavior_guides_title'), style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
              SizedBox(height: 10.h),
              _buildCategoryTabs(),
              SizedBox(height: 8.h),
              _buildTopicFilterChips(),
              SizedBox(height: 14.h),
              if (guides.isEmpty)
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 18.h),
                    child: Text(
                      AppLanguage.of(context).translateDynamic('Bu konuda henüz rehber bulunmuyor, Tümü sekmesine bakabilirsiniz.'),
                      style: TextStyle(color: Colors.grey, fontSize: 12.5.sp),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                ...guides.map((g) => Padding(
                  padding: EdgeInsets.only(bottom: 12.0.h),
                  child: _buildGuideCard(g),
                )),
              SizedBox(height: 20.h),
              const PatiBannerAdWidget(),
              SizedBox(height: 30.h),
            ],
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    final appLang = AppLanguage.of(context);
    final categories = ['Seçili Dost', 'Köpek', 'Kedi', 'Kuş', 'Tavşan', 'Hamster', 'Balık'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.map((cat) {
          final isSel = _activeCategoryTab == cat;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: ChoiceChip(
              label: Text(
                cat == 'Seçili Dost' ? appLang.translate('selected_pet') : appLang.translatePetType(cat),
                style: TextStyle(
                  color: isSel ? Colors.white : AppTheme.textDark,
                  fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                  fontSize: 12.sp,
                ),
              ),
              selected: isSel,
              selectedColor: const Color(0xFF16A085),
              backgroundColor: Colors.white,
              onSelected: (s) {
                if (s) setState(() => _activeCategoryTab = cat);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTopicFilterChips() {
    final appLang = AppLanguage.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: _topics.map((t) {
          final isSel = _activeTopicTab == t;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: ChoiceChip(
              label: Text(
                appLang.translateDynamic(t),
                style: TextStyle(
                  color: isSel ? Colors.white : const Color(0xFF0E6251),
                  fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                  fontSize: 11.5.sp,
                ),
              ),
              selected: isSel,
              selectedColor: const Color(0xFF0E6251),
              backgroundColor: const Color(0xFFE8F8F5),
              onSelected: (s) {
                if (s) setState(() => _activeTopicTab = t);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final appLang = AppLanguage.of(context);
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark, size: 18),
          ),
        ),
        SizedBox(width: 12.w),
        const Icon(Icons.pets, color: Color(0xFF1B5E20), size: 28),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appLang.translate('app_title'),
                style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                appLang.translate('behavior_guides_sub'),
                style: TextStyle(fontSize: 11.sp, color: AppTheme.textLight),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const PageGuideButton(pageKey: 'behavior'),
      ],
    );
  }

  Widget _buildTitleCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: const Color(0xFF16A085),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 32),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLanguage.of(context).translate('behavior'), style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
                SizedBox(height: 4.h),
                Text(AppLanguage.of(context).translate('behavior_sub'), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight, height: 1.3)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPetSelector() {
    return SizedBox(
      height: 65.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: GlobalState.pets.length + 1,
        itemBuilder: (context, index) {
          if (index == GlobalState.pets.length) {
            return GestureDetector(
              onTap: _showAddPetModal,
              child: Container(
                margin: EdgeInsets.only(left: 8.w, right: 16.w),
                width: 55.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: const Icon(Icons.add, color: AppTheme.primary, size: 28),
              ),
            );
          }

          final pet = GlobalState.pets[index];
          final isSelected = index == _selectedPetIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedPetIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.only(right: 14.w),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: isSelected
                    ? [BoxShadow(color: AppTheme.primary.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))]
                    : [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: const Offset(0, 2))],
              ),
              child: Row(
                children: [
                  CircleAvatar(radius: 18.r, backgroundImage: GlobalState.getPetImage(pet['image'], pet['type'] ?? 'Köpek')),
                  SizedBox(width: 10.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(pet['name'], style: TextStyle(color: isSelected ? Colors.white : AppTheme.textDark, fontWeight: FontWeight.bold, fontSize: 13.sp)),
                      Text(AppLanguage.of(context).translatePetType(pet['type']), style: TextStyle(color: isSelected ? Colors.white70 : AppTheme.textLight, fontSize: 10.5.sp)),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildIssueCard(Map<String, dynamic> issue, int index) {
    final appLang = AppLanguage.of(context);
    Color cardColor = (issue['color'] is Color) ? issue['color'] : const Color(0xFF16A085);

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: () => _showActionModal(issue: issue, index: index),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(color: cardColor.withOpacity(0.1), shape: BoxShape.circle),
                  child: Icon(Icons.warning_amber_rounded, color: cardColor, size: 26),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              appLang.translateDynamic(issue['title'] ?? ''),
                              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Material(
                            color: const Color(0xFF16A085).withOpacity(0.12),
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => _showActionModal(issue: issue, index: index),
                              child: Padding(
                                padding: EdgeInsets.all(12.w),
                                child: const Icon(Icons.edit_rounded, color: Color(0xFF16A085), size: 20),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Text('${appLang.translate('form_severity')}: ${appLang.translateDynamic(issue['severity'])}', style: TextStyle(fontSize: 12.sp, color: cardColor, fontWeight: FontWeight.bold)),
                          SizedBox(width: 12.w),
                          const Icon(Icons.calendar_today_rounded, size: 12, color: AppTheme.textLight),
                          SizedBox(width: 4.w),
                          Text(appLang.translateDate(issue['date'] ?? ''), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight)),
                        ],
                      ),
                      if (issue['notes'] != null && issue['notes'].toString().isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 6.0.h),
                          child: Text(appLang.translateDynamic(issue['notes']), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight, height: 1.3)),
                        )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGuideCard(Map<String, String> guide) {
    final appLang = AppLanguage.of(context);
    return InkWell(
      onTap: () => _showGuideDetailModal(guide),
      borderRadius: BorderRadius.circular(18.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(color: const Color(0xFF16A085).withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.psychology_rounded, color: Color(0xFF16A085), size: 22),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6.r)),
                    child: Text(appLang.translatePetType(guide['category'] ?? ''), style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
                  ),
                  SizedBox(height: 6.h),
                  Text(appLang.translateBehaviorTitle(guide['title'] ?? ''), style: TextStyle(fontSize: 14.5.sp, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                  SizedBox(height: 4.h),
                  Text(appLang.translateBehaviorDesc(guide['title'] ?? '', guide['desc'] ?? ''), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
