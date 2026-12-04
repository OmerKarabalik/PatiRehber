import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../localization/app_language.dart';
import '../theme/app_theme.dart';

class PageGuideInfo {
  final String title;
  final String summary;
  final List<String> steps;
  final String tip;
  final IconData icon;
  final Color color;

  const PageGuideInfo({
    required this.title,
    required this.summary,
    required this.steps,
    required this.tip,
    required this.icon,
    required this.color,
  });
}

class PageGuideButton extends StatelessWidget {
  final String pageKey;
  final Color? iconColor;
  final Color? backgroundColor;

  const PageGuideButton({
    super.key,
    required this.pageKey,
    this.iconColor,
    this.backgroundColor,
  });

  static const Map<String, PageGuideInfo> _guides = {
    'home': PageGuideInfo(
      title: 'Ana Sayfa Nasıl Kullanılır?',
      summary: 'Evcil dostunuzun tüm bakım, sağlık, beslenme ve eğitim araçlarına tek yerden hızla ulaşabilirsiniz.',
      steps: [
        'Üstteki arama çubuğuna merak ettiğiniz konuyu yazarak doğrudan ilgili rehbere gidin.',
        'Ortadaki 6 renkli karttan Sağlık, Beslenme, Bakım, Eğitim, Davranış veya Bakıcı alanını açın.',
        'Alttaki menünün ortasındaki yeşil (+) butonuyla hızlıca aşı, randevu veya PDF pasaport oluşturun.',
      ],
      tip: 'Alt menüdeki sekmelerle dostunuzun profiline, hatırlatıcılara ve dil ayarlarına anında geçebilirsiniz.',
      icon: Icons.home_rounded,
      color: Color(0xFF1E824C),
    ),
    'my_pet': PageGuideInfo(
      title: 'Dostum & Dijital Pasaport Nasıl Kullanılır?',
      summary: 'Evcil hayvanınızın kimlik bilgilerini, kilosunu, fotoğrafını ve resmi PDF sağlık pasaportunu buradan yönetirsiniz.',
      steps: [
        'Üstteki yeşil pasaport kartından "Düzenle" ile yaş, kilo, cins ve mikroçip bilgilerini güncelleyin.',
        '"PDF Pasaport" butonuna basarak veteriner veya seyahatler için resmi sağlık çıktısı alın.',
        'Birden fazla evcil dostunuz varsa üstteki seçiciden "+" ile yeni dost ekleyebilirsiniz.',
      ],
      tip: 'Düzenli kilo takibi, hastalıkların erken fark edilmesinde en önemli göstergedir.',
      icon: Icons.pets_rounded,
      color: Color(0xFF27AE60),
    ),
    'reminders': PageGuideInfo(
      title: 'Hatırlatıcılar Nasıl Kullanılır?',
      summary: 'Aşı, ilaç, mama ve veteriner randevularını unutmamak için sesli/bildirimli alarmlar kurabilirsiniz.',
      steps: [
        '"Yeni Hatırlatıcı" butonuna basıp başlık, tarih ve saat seçin.',
        'Tek seferlik veya günlük/haftalık tekrarlayan hatırlatma belirleyin.',
        'Tamamladığınız görevleri yanındaki kutucuğa basarak işaretleyin.',
      ],
      tip: 'İlaç saatlerini ve aylık parazit damlalarını kurarak hiçbir dozu atlamayın.',
      icon: Icons.notifications_active_rounded,
      color: Color(0xFFE67E22),
    ),
    'profile': PageGuideInfo(
      title: 'Profil & Ayarlar Nasıl Kullanılır?',
      summary: 'Uygulama dilini değiştirebilir, hesap bilgilerinizi ve PatiPlus PRO üyeliğinizi yönetebilirsiniz.',
      steps: [
        'Dil seçeneklerinden Türkçe, İngilizce, Almanca, Fransızca, İspanyolca, İtalyanca veya Rusça seçin.',
        'PatiPlus PRO kartına basarak ömür boyu reklamsız deneyim ve beklemesiz PDF pasaport açabilirsiniz.',
        'Yedekleme ve gizlilik ayarlarınızı bu ekrandan kontrol edin.',
      ],
      tip: 'Dil değiştirdiğinizde tüm rehberler ve butonlar anında seçtiğiniz dile çevrilir.',
      icon: Icons.person_rounded,
      color: Color(0xFF2980B9),
    ),
    'health': PageGuideInfo(
      title: 'Sağlık Merkezi Nasıl Kullanılır?',
      summary: 'Aşı takvimi, veteriner randevuları, hastalık belirtileri, ilaçlar ve acil durum müdahalelerini buradan yönetin.',
      steps: [
        'Öncelikle üstten işlem yapmak istediğiniz evcil dostunuzu seçin.',
        'Belirti gördüğünüzde "Hastalık Belirtileri" kartına girip seçenekli analiz yapın.',
        'Aşı ve ilaçları düzenli kaydederek dostunuzun dijital sağlık geçmişini oluşturun.',
      ],
      tip: 'Acil bir durumda "Acil Durumlar" kutusuna basarak ilk yardım adımlarını hemen okuyabilirsiniz.',
      icon: Icons.favorite_rounded,
      color: Color(0xFFE74C3C),
    ),
    'symptoms': PageGuideInfo(
      title: 'Hastalık Analizi Nasıl Kullanılır?',
      summary: 'Dostunuzda gördüğünüz reaksiyonları seçerek olası hastalıkları ve aciliyet derecesini anında öğrenebilirsiniz.',
      steps: [
        'Sorun gördüğünüz vücut bölgesinin penceresine (Sindirim, Solunum, Göz/Kulak vb.) dokunup açın.',
        'Gördüğünüz tüm belirtileri işaretleyin; aşağıda olası hastalıklar ve aciliyet durumu otomatik çıkar.',
        'Sonucu "Belirtilerime Kaydet" ile kaydedip veterinerinize gösterebilirsiniz.',
      ],
      tip: 'Kırmızı "ACİL" uyarısı gördüğünüz durumlarda vakit kaybetmeden veteriner hekime başvurun.',
      icon: Icons.fact_check_rounded,
      color: Color(0xFF2E7D32),
    ),
    'vaccines': PageGuideInfo(
      title: 'Aşı Takvimi Nasıl Kullanılır?',
      summary: 'Dostunuzun geçmiş ve gelecek aşılarını takip edin, alttaki rehberden hangi aşının ne zaman gerektiğini öğrenin.',
      steps: [
        'Üstteki "Aşı Ekle" butonuyla yaptırdığınız veya planladığınız aşıları tarihle kaydedin.',
        'Alttaki "Aşı & Parazit Öğretici Rehberi"nden türünüze göre eksik temel aşılarınızı kontrol edin.',
        'Eksik gördüğünüz aşının altındaki "Takvimime Ekle" butonuna basıp tek dokunuşla ekleyin.',
      ],
      tip: 'Aşıdan 3-5 gün önce iç parazit uygulamasının yapılmış olması aşının tutması için önemlidir.',
      icon: Icons.vaccines_rounded,
      color: Color(0xFF2E7D32),
    ),
    'nutrition': PageGuideInfo(
      title: 'Beslenme Rehberi Nasıl Kullanılır?',
      summary: 'Günlük kalori/su takibinin yanında dostunuza ne yedireceğinizi, miktarları ve yasaklı gıdaları öğrenin.',
      steps: [
        '"Ne Yedirelim?" bölümünde tür ve kategori seçerek pratik tarifleri ve porsiyonları okuyun.',
        'Günlük su ve öğün halkalarından dostunuzun gün içinde ne kadar yediğini işaretleyin.',
        'Alttaki "Güvenli & Zehirli Gıdalar" listesinden zararlı yiyecekleri mutlaka kontrol edin.',
      ],
      tip: 'Ev yapımı öğünlerde asla tuz, soğan, sarımsak ve baharat kullanmayın.',
      icon: Icons.restaurant_menu_rounded,
      color: Color(0xFFE67E22),
    ),
    'care': PageGuideInfo(
      title: 'Bakım Rehberi Nasıl Kullanılır?',
      summary: 'Tüy tarama, banyo, tırnak, kulak ve diş bakımını adım adım öğrenip haftalık bakım listesini takip edin.',
      steps: [
        'Dostunuzun türüne göre açılan bakım kartlarına dokunarak adım adım uygulama rehberini okuyun.',
        'Haftalık bakım kontrol listesinden yaptığınız temizlik ve bakımları işaretleyin.',
        'En alttaki "Doğru Bilinen Yanlışlar" kısmından yaygın hataları öğrenin.',
      ],
      tip: 'Bakım işlemlerini kısa tutup ardından ödül vererek dostunuzun sevmesini sağlayın.',
      icon: Icons.spa_rounded,
      color: Color(0xFF8E44AD),
    ),
    'education': PageGuideInfo(
      title: 'Eğitim Rehberi Nasıl Kullanılır?',
      summary: 'Temel itaat, tuvalet ve sosyalleşme eğitimlerini pozitif yöntemlerle adım adım öğretir.',
      steps: [
        'Alttaki rehberler bölümünden hayvan türünüzü ve öğrenmek istediğiniz konuyu filtreleyin.',
        'Bir eğitim kartına dokunarak adım adım nasıl öğreteceğinizi okuyun.',
        '"Hedef Ekle" butonuyla çalıştığınız komutların ilerlemesini kaydedin.',
      ],
      tip: 'Kısa (5-10 dakikalık) ve ödül odaklı çalışmalar ceza yönteminden kat kat etkilidir.',
      icon: Icons.school_rounded,
      color: Color(0xFF00ACC1),
    ),
    'behavior': PageGuideInfo(
      title: 'Davranış Rehberi Nasıl Kullanılır?',
      summary: 'Havlama, tırmalama, ısırma veya korku gibi davranışların nedenlerini ve kesin çözüm adımlarını gösterir.',
      steps: [
        'Üstten yaşadığınız davranış sorununu kayıt altına alıp gelişimini takip edebilirsiniz.',
        'Alttaki tür ve konu filtrelerinden (İletişim, Alışkanlık, Stres vb.) ilgili rehberi seçin.',
        'Kartı açarak "Adım Adım Ne Yapmalısınız?" ve "Asla Yapmayın" kurallarını uygulayın.',
      ],
      tip: 'İstenmeyen davranışa bağırmak yerine doğru davranışı yaptığı saniye ödüllendirin.',
      icon: Icons.psychology_rounded,
      color: Color(0xFF16A085),
    ),
  };

  @override
  Widget build(BuildContext context) {
    final guide = _guides[pageKey] ?? _guides['home']!;
    final appLang = AppLanguage.of(context, listen: false);
    final effectiveColor = iconColor ?? guide.color;
    final effectiveBg = backgroundColor ?? effectiveColor.withValues(alpha: 0.12);

    return Tooltip(
      message: appLang.translateDynamic('Sayfa Kullanım Rehberi'),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showGuideSheet(context, guide),
          borderRadius: BorderRadius.circular(20.r),
          child: Container(
            padding: EdgeInsets.all(7.w),
            decoration: BoxDecoration(
              color: effectiveBg,
              shape: BoxShape.circle,
              border: Border.all(color: effectiveColor.withValues(alpha: 0.25)),
            ),
            child: Icon(
              Icons.help_outline_rounded,
              color: effectiveColor,
              size: 20.r,
            ),
          ),
        ),
      ),
    );
  }

  void _showGuideSheet(BuildContext context, PageGuideInfo guide) {
    final appLang = AppLanguage.of(context, listen: false);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Container(
              padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, MediaQuery.of(ctx).viewInsets.bottom + 24.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 44.w,
                        height: 5.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: guide.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Icon(guide.icon, color: guide.color, size: 24.r),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            appLang.translateDynamic(guide.title),
                            style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      appLang.translateDynamic(guide.summary),
                      style: TextStyle(fontSize: 13.sp, color: AppTheme.textLight, height: 1.45),
                    ),
                    SizedBox(height: 16.h),
                    ...guide.steps.asMap().entries.map((e) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 22.r,
                              height: 22.r,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: guide.color,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${e.key + 1}',
                                style: TextStyle(color: Colors.white, fontSize: 11.5.sp, fontWeight: FontWeight.bold),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Text(
                                appLang.translateDynamic(e.value),
                                style: TextStyle(fontSize: 13.sp, color: AppTheme.textDark, height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(height: 6.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: const Color(0xFFF39C12).withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.lightbulb_rounded, color: Color(0xFFE67E22), size: 18),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              appLang.translateDynamic(guide.tip),
                              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF6D4C41), fontWeight: FontWeight.w600, height: 1.35),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 18.h),
                    SizedBox(
                      width: double.infinity,
                      height: 46.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: guide.color,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
                          elevation: 0,
                        ),
                        child: Text(
                          appLang.translateDynamic('Anladım, Teşekkürler!'),
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
