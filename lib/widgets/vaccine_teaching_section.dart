import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../localization/app_language.dart';
import '../models/global_state.dart';
import '../theme/app_theme.dart';

class VaccineTeachingSection extends StatefulWidget {
  final String selectedPetType;
  final String selectedPetName;
  final void Function(String vaccineTitle)? onQuickAddVaccine;

  const VaccineTeachingSection({
    super.key,
    required this.selectedPetType,
    required this.selectedPetName,
    this.onQuickAddVaccine,
  });

  @override
  State<VaccineTeachingSection> createState() => _VaccineTeachingSectionState();
}

class _VaccineTeachingSectionState extends State<VaccineTeachingSection> {
  String _activePetTab = 'Seçili Dost';
  String _activeTopicTab = 'Tümü';

  static const List<String> _petTabs = [
    'Seçili Dost',
    'Köpek',
    'Kedi',
    'Kuş',
    'Tavşan',
    'Hamster',
    'Balık',
  ];

  static const List<String> _topicTabs = [
    'Tümü',
    'Yavru Dönemi',
    'Yıllık Tekrar',
    'Parazit (İç-Dış)',
    'Aşı Kuralları',
  ];

  static const Map<String, List<Map<String, String>>> _guidesByPet = {
    'Köpek': [
      {
        'topic': 'Yavru Dönemi',
        'vaccineKey': 'Karma',
        'title': 'Karma Aşı (DHPPi-L) – En Kritik Koruma',
        'when': '6-8. haftada 1. doz başlar, 21 gün arayla 2 veya 3 doz tamamlanır. Sonra yılda 1 kez tekrarlanır.',
        'why': 'Ölümcül Gençlik Hastalığı (Distemper), Kanlı İshal (Parvovirüs) ve Hepatite karşı hayati koruma sağlar.',
        'tip': 'Karma aşı serisi bitip üzerinden 1 hafta geçmeden yavruyu sokakta toprağa basmaya ve aşısız köpeklerle temasa çıkarmayın.',
      },
      {
        'topic': 'Yıllık Tekrar',
        'vaccineKey': 'Kuduz',
        'title': 'Kuduz Aşısı (Yasal Zorunluluk)',
        'when': '12. haftadan (3 aylıktan) itibaren yapılır ve her yıl 1 kez tekrarlanır.',
        'why': 'Hem dostunuzu hem sizi koruyan, belediye ve seyahatlerde mikroçip pasaportunda zorunlu olan tek aşıdır.',
        'tip': 'Mikroçip takılmadan yapılan kuduz aşıları resmi pasaporta işlenemez; ilk aşıyla çip işlemini birlikte yaptırın.',
      },
      {
        'topic': 'Yıllık Tekrar',
        'vaccineKey': 'Bronşin',
        'title': 'Bronşin (Kennel Cough) & Corona Aşıları',
        'when': 'Yavruda 8-10. haftada 2 doz, yetişkinde yılda 1 kez (özellikle pansiyon/parka gidenlerde).',
        'why': 'Köpek parkları ve otellerde hızla bulaşan şiddetli öksürük ve bağırsak enfeksiyonunu önler.',
        'tip': 'Köpek oteline veya kuaföre bırakmadan en az 2 hafta önce Bronşin aşısının güncel olduğundan emin olun.',
      },
      {
        'topic': 'Parazit (İç-Dış)',
        'vaccineKey': 'Parazit',
        'title': 'İç ve Dış Parazit Takvimi (Aylık / 2-3 Aylık)',
        'when': 'İç parazit (hap/damla) 2-3 ayda bir; Dış parazit (ense damlası veya tablet) ayda 1 veya 3 ayda 1 uygulanır.',
        'why': 'Pire, kene ve bağırsak kurtları hem köpeğe kan paraziti/kansızlık yapar hem de evdeki insanlara bulaşabilir.',
        'tip': 'Aşıdan 3-5 gün önce iç parazit yapılmalıdır; paraziti olan köpeğe aşı yapılırsa bağışıklık tam tutmaz.',
      },
      {
        'topic': 'Aşı Kuralları',
        'title': 'Aşı Öncesi & Sonrası Bilmeniz Gerekenler',
        'when': 'Her aşı randevusunda dikkat edilmelidir.',
        'why': 'Aşı sonrası 24 saat hafif halsizlik, iştahsızlık ve iğne yerinde küçük şişlik normal bağışıklık tepkisidir.',
        'tip': 'Aşıdan sonraki 48 saat köpeği yıkamayın ve ağır yürüyüşe çıkarmayın. Yüzde şişme veya kusma olursa hemen veterinere dönün.',
      },
    ],
    'Kedi': [
      {
        'topic': 'Yavru Dönemi',
        'vaccineKey': 'Karma',
        'title': 'Kedi Karma Aşısı (FVRCP)',
        'when': '8. haftada 1. doz, 21 gün sonra 2. doz yapılır. Yetişkinlikte yılda 1 kez tekrarlanır.',
        'why': 'Ölümcül Gençlik Hastalığı (Panleukopenia) ve Kedi Nezlesi (Herpes/Calici) virüslerine karşı korur.',
        'tip': 'Evden hiç çıkmayan kedilere bile ayakkabı altından virüs taşınabildiği için karma aşı mutlaka yapılmalıdır.',
      },
      {
        'topic': 'Yıllık Tekrar',
        'vaccineKey': 'Lösemi',
        'title': 'Lösemi Aşısı (FeLV) & Kuduz Aşısı',
        'when': 'Kuduz 12. haftadan itibaren yılda 1; Lösemi (test negatif çıkarsa) 9-10. haftada 2 doz ve yılda 1 kez.',
        'why': 'Bağışıklığı çökerten Kedi Lösemisi ve kuduz riskine karşı tam koruma sağlar.',
        'tip': 'Lösemi aşısı yapılmadan önce mutlaka hızlı kan testi (FeLV testi) yapılmalıdır.',
      },
      {
        'topic': 'Parazit (İç-Dış)',
        'vaccineKey': 'Parazit',
        'title': 'İç & Dış Parazit Ense Damlası / Hapı',
        'when': 'Ev kedilerinde genellikle 2-3 ayda bir iç/dış parazit; dışarı çıkanlarda her ay.',
        'why': 'Bağırsak parazitleri yavru kedilerde karın şişliği ve gelişim geriliği yapar; pireler ise alerjiye yol açar.',
        'tip': 'Ense damlasını kedinin yalayamayacağı tam iki kürek kemiğinin ortasındaki ense derisine damlatın (tüye değil deriye).',
      },
      {
        'topic': 'Aşı Kuralları',
        'title': 'Kedi Aşısı Sonrası Bakım & Gözlem',
        'when': 'Aşıdan sonraki ilk 24-48 saat.',
        'why': 'Kediler aşı sonrası 1 gün boyunca daha çok uyuyabilir ve dokunulmak istemeyebilir; bu normaldir.',
        'tip': 'Aşı günlerinde banyo yaptırmayın, soğukta bırakmayın ve sakin, sessiz bir uyku alanı sunun.',
      },
    ],
    'Kuş': [
      {
        'topic': 'Aşı Kuralları',
        'title': 'Kuşlarda Aşı Yapılır mı?',
        'when': 'Muhabbet kuşu, sultan papağanı ve kanaryalar için rutin ticari aşı bulunmaz (sadece kümes/güvercinlerde özel aşılar vardır).',
        'why': 'Küçük kafes kuşlarında koruma aşıyla değil, hijyen, karantina ve doğru beslenme ile sağlanır.',
        'tip': 'Eve yeni bir kuş aldığınızda hastalık bulaştırmamak için mevcut kuşlarınızla en az 21 gün ayrı odada (karantina) tutun.',
      },
      {
        'topic': 'Parazit (İç-Dış)',
        'title': 'Kuşlarda Dış Parazit (Bit/Akar) Koruması',
        'when': '6 ayda bir veya kaşıntı/tüy dökme görüldüğünde veteriner kontrolüyle.',
        'why': 'Kırmızı akarlar gece kuşun kanını emerek kansızlık ve halsizlik yapar.',
        'tip': 'Kafes ve tahta tünekleri düzenli kaynar suyla yıkayın; enseye veteriner onaylı ivermektin damlası dışında sprey sıkmayın.',
      },
    ],
    'Tavşan': [
      {
        'topic': 'Yıllık Tekrar',
        'title': 'Mixomatozis ve RHD1 / RHD2 Viral Aşıları',
        'when': '5-6. haftadan itibaren başlanır, ülkenizdeki veteriner protokolüne göre 6-12 ayda bir tekrarlanır.',
        'why': 'Sivrisinek ve temasla bulaşan bu iki virüs tavşanlarda çok hızlı ölümcül seyreder; aşısı koruyucudur.',
        'tip': 'Özellikle bahçeye çıkan veya sinek giren evlerde egzotik hayvan veterinerinize aşı stokunu sorun.',
      },
      {
        'topic': 'Parazit (İç-Dış)',
        'title': 'Tavşanlarda Parazit Damlası Uyarısı!',
        'when': 'Veteriner kontrolünde gerektiğinde.',
        'why': 'Köpekler için üretilen Fipronil (Frontline vb.) içeren damlalar tavşanlar için ÖLÜMCÜL ZEHİRDİR!',
        'tip': 'Tavşanınıza ASLA kedi/köpek parazit damlası sürmeyin; sadece egzotik veterinerin verdiği güvenli damlayı kullanın.',
      },
    ],
    'Hamster': [
      {
        'topic': 'Aşı Kuralları',
        'title': 'Hamsterlarda Aşı ve Sağlık Koruması',
        'when': 'Hamsterlar için rutin bir aşı takvimi yoktur.',
        'why': 'Küçük kemirgenlerde bağışıklık hijyenik kafes, doğru ısı (20-24°C) ve stressiz yaşamla korunur.',
        'tip': 'Kafesi ayda 1 komple dezenfekte edin (ama kokusunu tamamen kaybetmemesi için temiz talaşın içine az eski kuru talaş karıştırın).',
      },
    ],
    'Balık': [
      {
        'topic': 'Aşı Kuralları',
        'title': 'Balıklarda Aşı Yerine Karantina & Su Dengesi',
        'when': 'Akvaryuma yeni balık alırken.',
        'why': 'Süs balıklarında aşı uygulanmaz; yeni gelen balıktaki beyaz benek veya mantar tüm akvaryumu hasta edebilir.',
        'tip': 'Yeni aldığınız balıkları ana akvaryuma koymadan önce varsa ayrı küçük bir karantina tankında 1 hafta gözlemleyin.',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final appLang = AppLanguage.of(context);
    final effectivePet = _activePetTab == 'Seçili Dost' ? widget.selectedPetType : _activePetTab;
    final allItems = _guidesByPet[effectivePet] ?? _guidesByPet['Köpek']!;
    final filtered = _activeTopicTab == 'Tümü'
        ? allItems
        : allItems.where((g) => g['topic'] == _activeTopicTab).toList();

    final vaccines = GlobalState.vaccines[widget.selectedPetName] ?? [];
    final checkableItems = allItems.where((g) => (g['vaccineKey'] ?? '').isNotEmpty).toList();
    final matchedCount = checkableItems.where((g) {
      final key = g['vaccineKey']!.toLowerCase();
      return vaccines.any((v) => (v['title']?.toString().toLowerCase() ?? '').contains(key));
    }).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (checkableItems.isNotEmpty) ...[
          Container(
            margin: EdgeInsets.only(bottom: 14.h),
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: matchedCount == checkableItems.length
                  ? const Color(0xFFE8F5E9)
                  : const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: matchedCount == checkableItems.length
                    ? const Color(0xFF2E7D32).withValues(alpha: 0.35)
                    : const Color(0xFFF39C12).withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  matchedCount == checkableItems.length
                      ? Icons.verified_rounded
                      : Icons.fact_check_rounded,
                  color: matchedCount == checkableItems.length
                      ? const Color(0xFF2E7D32)
                      : const Color(0xFFE67E22),
                  size: 24,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.selectedPetName} ${appLang.translateDynamic('Aşı Kontrol Özeti')}: $matchedCount / ${checkableItems.length} ${appLang.translateDynamic('Takvimde')}',
                        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        matchedCount == checkableItems.length
                            ? appLang.translateDynamic('Harika! Bu tür için tüm temel aşı ve parazitler takviminizde kayıtlı.')
                            : appLang.translateDynamic('Aşağıdaki eksik temel aşıları tek dokunuşla takviminize ekleyebilirsiniz.'),
                        style: TextStyle(fontSize: 11.sp, color: AppTheme.textLight),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(Icons.school_rounded, color: Color(0xFF1B5E20), size: 22),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appLang.translateDynamic('Aşı & Parazit Öğretici Rehberi'),
                    style: TextStyle(fontSize: 16.5.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                  ),
                  Text(
                    '${widget.selectedPetName} ${appLang.translateDynamic('için hangi aşı ne zaman yapılır, neden önemlidir?')}',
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
                  selectedColor: const Color(0xFF2E7D32),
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
            children: _topicTabs.map((topic) {
              final isSel = _activeTopicTab == topic;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: ChoiceChip(
                  label: Text(
                    appLang.translateDynamic(topic),
                    style: TextStyle(
                      color: isSel ? Colors.white : const Color(0xFF1B5E20),
                      fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                      fontSize: 11.5.sp,
                    ),
                  ),
                  selected: isSel,
                  selectedColor: const Color(0xFF1B5E20),
                  backgroundColor: const Color(0xFFE8F5E9),
                  onSelected: (s) {
                    if (s) setState(() => _activeTopicTab = topic);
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
                appLang.translateDynamic('Bu tür için bu sekmede özel bir madde yok, Tümü sekmesine bakabilirsiniz.'),
                style: TextStyle(color: Colors.grey, fontSize: 12.5.sp),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...filtered.map((item) => _buildGuideCard(item, appLang)),
      ],
    );
  }

  Widget _buildGuideCard(Map<String, String> item, AppLanguage appLang) {
    final vaccineKey = item['vaccineKey'] ?? '';
    final vaccines = GlobalState.vaccines[widget.selectedPetName] ?? [];
    Map<String, dynamic>? matchedVaccine;
    if (vaccineKey.isNotEmpty) {
      for (final v in vaccines) {
        if ((v['title']?.toString().toLowerCase() ?? '').contains(vaccineKey.toLowerCase())) {
          matchedVaccine = v;
          break;
        }
      }
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: matchedVaccine != null
              ? const Color(0xFF27AE60).withValues(alpha: 0.45)
              : const Color(0xFF2E7D32).withValues(alpha: 0.2),
        ),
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
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  appLang.translateDynamic(item['topic']!),
                  style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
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
          _buildRow(Icons.schedule_rounded, const Color(0xFF2980B9), appLang.translateDynamic('Ne Zaman:'), appLang.translateDynamic(item['when']!)),
          SizedBox(height: 6.h),
          _buildRow(Icons.shield_rounded, const Color(0xFF2E7D32), appLang.translateDynamic('Neden Önemli:'), appLang.translateDynamic(item['why']!)),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              '💡 ${appLang.translateDynamic('Bakıcı İpucu:')} ${appLang.translateDynamic(item['tip']!)}',
              style: TextStyle(fontSize: 11.5.sp, color: const Color(0xFF795548), fontWeight: FontWeight.w600, height: 1.35),
            ),
          ),
          if (vaccineKey.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (matchedVaccine != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle_rounded, color: Color(0xFF27AE60), size: 15),
                        SizedBox(width: 5.w),
                        Text(
                          '${appLang.translateDynamic('Takvimde Ekli')} (${appLang.translateDynamic(matchedVaccine['status']?.toString() ?? 'Planlandı')})',
                          style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
                        ),
                      ],
                    ),
                  )
                else if (widget.onQuickAddVaccine != null)
                  TextButton.icon(
                    onPressed: () => widget.onQuickAddVaccine!(item['title']!.split('–').first.trim()),
                    icon: const Icon(Icons.add_circle_outline_rounded, size: 16, color: Color(0xFF2E7D32)),
                    label: Text(
                      appLang.translateDynamic('Takvimime Ekle'),
                      style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: const Color(0xFF2E7D32)),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(IconData icon, Color color, String label, String text) {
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
