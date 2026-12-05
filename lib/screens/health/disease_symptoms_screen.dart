import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../models/global_state.dart';
import '../../theme/app_theme.dart';
import '../../localization/app_language.dart';
import '../../widgets/responsive_center.dart';
import '../../services/ad_service.dart';
import '../../services/symptom_analysis_service.dart';
import '../../widgets/page_guide_button.dart';

class DiseaseSymptomsScreen extends StatefulWidget {
  @override
  _DiseaseSymptomsScreenState createState() => _DiseaseSymptomsScreenState();
}

class _DiseaseSymptomsScreenState extends State<DiseaseSymptomsScreen> {
  int _selectedPetIndex = 0;
  final Set<String> _selectedSymptomIds = {};
  String _guidePetTab = 'Seçili Dost';
  String _guideTopicTab = 'Tümü';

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
                    items: ['Köpek', 'Kedi', 'Kuş', 'Tavşan', 'Hamster', 'Balık', 'Diğer'].map((t) => DropdownMenuItem(value: t, child: Text(appLang.translatePetType(t)))).toList(),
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

  void _showActionModal({Map<String, dynamic>? sym, int? index}) {
    final appLang = AppLanguage.of(context, listen: false);
    final titleController = TextEditingController(text: sym != null ? appLang.translateDynamic(sym['title']?.toString() ?? '') : '');
    final dateController = TextEditingController(text: sym != null ? appLang.translateDate(sym['date']?.toString() ?? '') : appLang.translate('today'));
    final notesController = TextEditingController(text: sym != null ? appLang.translateDynamic(sym['notes']?.toString() ?? '') : '');
    String severity = sym != null ? (sym['severity']?.toString() ?? 'Hafif') : 'Hafif';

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
                          sym != null ? appLang.translate('edit_symptom') : appLang.translate('new_symptom'),
                          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                        ),
                        if (sym != null && index != null)
                          IconButton(
                            tooltip: appLang.translate('delete'),
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 24),
                            onPressed: () {
                              final petName = GlobalState.pets[_selectedPetIndex]['name'];
                              setState(() {
                                if (GlobalState.symptoms[petName] != null && index < GlobalState.symptoms[petName]!.length) {
                                  GlobalState.symptoms[petName]!.removeAt(index);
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
                    TextField(controller: titleController, decoration: InputDecoration(labelText: appLang.translate('symptom_name_hint'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 12.h),
                    TextField(controller: dateController, decoration: InputDecoration(labelText: appLang.translate('date'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 12.h),
                    TextField(controller: notesController, maxLines: 2, decoration: InputDecoration(labelText: appLang.translate('notes_desc'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)))),
                    SizedBox(height: 16.h),
                    Text(appLang.translate('severity'), style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                    SizedBox(height: 8.h),
                    Wrap(
                      spacing: 8,
                      children: [
                        {'key': 'Hafif', 'label': appLang.translate('severity_mild'), 'color': const Color(0xFF2ECC71)},
                        {'key': 'Orta', 'label': appLang.translate('severity_moderate'), 'color': const Color(0xFFF39C12)},
                        {'key': 'Yüksek', 'label': appLang.translate('severity_severe'), 'color': const Color(0xFFE74C3C)},
                      ].map((item) {
                        bool isSelected = severity == item['key'];
                        Color color = item['color'] as Color;
                        return ChoiceChip(
                          label: Text(item['label'] as String, style: TextStyle(color: isSelected ? Colors.white : color)),
                          selected: isSelected,
                          selectedColor: color,
                          onSelected: (selected) {
                            if (selected) setModalState(() => severity = item['key'] as String);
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
                              Color c = severity == 'Hafif' ? const Color(0xFF2ECC71) : severity == 'Orta' ? const Color(0xFFF39C12) : const Color(0xFFE74C3C);
                              final petName = GlobalState.pets[_selectedPetIndex]['name'];
                              GlobalState.symptoms.putIfAbsent(petName, () => []);
                              if (index != null && index < GlobalState.symptoms[petName]!.length) {
                                GlobalState.symptoms[petName]![index] = {'title': title, 'date': date, 'severity': severity, 'notes': notes, 'color': c};
                              } else {
                                GlobalState.symptoms[petName]!.insert(0, {'title': title, 'date': date, 'severity': severity, 'notes': notes, 'color': c});
                              }
                            });
                            Navigator.pop(context);
                            AdService.onActionCompleted();
                          }
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2ECC71), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))),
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

  @override
  Widget build(BuildContext context) {
    if (_selectedPetIndex >= GlobalState.pets.length) {
      _selectedPetIndex = 0;
    }
    final pet = GlobalState.pets.isNotEmpty ? GlobalState.pets[_selectedPetIndex] : {'name': 'Max', 'type': 'Köpek'};
    final petName = pet['name'] ?? 'Max';
    final petType = pet['type']?.toString() ?? 'Köpek';
    final symptoms = GlobalState.symptoms[petName] ?? [];

    final String effectiveGuidePet = _guidePetTab == 'Seçili Dost' ? petType : _guidePetTab;
    final allPetGuides = SymptomAnalysisService.getGuidesForPet(effectiveGuidePet);
    final filteredGuides = _guideTopicTab == 'Tümü'
        ? allPetGuides
        : allPetGuides.where((g) => g['topic'] == _guideTopicTab).toList();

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
                _buildInteractiveSymptomAnalyzer(petName, petType),
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppLanguage.of(context).translate('symptoms_list'),
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ElevatedButton.icon(
                      onPressed: () => _showActionModal(),
                      icon: const Icon(Icons.add, color: Colors.white, size: 16),
                      label: Text(
                        AppLanguage.of(context).translate('add_symptom_btn').replaceAll('+ ', '').replaceAll('+', '').trim(),
                        style: TextStyle(color: Colors.white, fontSize: 13.sp, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2ECC71),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                        minimumSize: Size.zero,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 14.h),
                if (symptoms.isEmpty)
                  Center(child: Padding(padding: const EdgeInsets.all(16), child: Text(AppLanguage.of(context).translate('no_symptoms_recorded'), style: const TextStyle(color: Colors.grey))))
                else
                  ...symptoms.asMap().entries.map((entry) => Padding(
                    padding: EdgeInsets.only(bottom: 12.0.h),
                    child: _buildSymptomCard(entry.value, entry.key),
                  )),
                SizedBox(height: 24.h),
                Text(AppLanguage.of(context).translate('common_symptoms_guide'), style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
                SizedBox(height: 6.h),
                Text(
                  AppLanguage.of(context).translateDynamic('Hayvan türüne ve konuya göre hastalık belirtilerini öğrenin.'),
                  style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight),
                ),
                SizedBox(height: 12.h),
                _buildGuidePetTabs(),
                SizedBox(height: 8.h),
                _buildGuideTopicTabs(),
                SizedBox(height: 14.h),
                if (filteredGuides.isEmpty)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        AppLanguage.of(context).translateDynamic('Bu konuda henüz rehber bulunmuyor.'),
                        style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                      ),
                    ),
                  )
                else
                  ...filteredGuides.map((guide) => Padding(
                    padding: EdgeInsets.only(bottom: 12.0.h),
                    child: _buildGuideCard(guide),
                  )),
                SizedBox(height: 20.h),
                const PatiBannerAdWidget(),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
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
                appLang.translate('app_subtitle'),
                style: TextStyle(fontSize: 11.sp, color: AppTheme.textLight),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const PageGuideButton(pageKey: 'symptoms'),
      ],
    );
  }

  Widget _buildTitleCard() {
    final appLang = AppLanguage.of(context);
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
              color: const Color(0xFF2ECC71),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: const Icon(Icons.search_rounded, color: Colors.white, size: 32),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appLang.translate('disease_symptoms'), style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
                SizedBox(height: 4.h),
                Text(appLang.translate('symptoms_desc'), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight, height: 1.3)),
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

  Widget _buildSymptomCard(Map<String, dynamic> sym, int index) {
    final appLang = AppLanguage.of(context);
    Color symColor = (sym['color'] is Color) ? sym['color'] : const Color(0xFF2ECC71);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: () => _showActionModal(sym: sym, index: index),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(color: symColor.withOpacity(0.1), shape: BoxShape.circle),
                  child: Icon(Icons.warning_amber_rounded, color: symColor, size: 26),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              appLang.translateDynamic(sym['title']),
                              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                            decoration: BoxDecoration(color: symColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8.r)),
                            child: Text(
                              '${appLang.translate('severity')}: ${appLang.translateDynamic(sym['severity'])}',
                              style: TextStyle(fontSize: 10.sp, color: symColor, fontWeight: FontWeight.bold),
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Material(
                            color: const Color(0xFF2ECC71).withOpacity(0.12),
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => _showActionModal(sym: sym, index: index),
                              child: Padding(
                                padding: EdgeInsets.all(8.w),
                                child: const Icon(Icons.edit_rounded, color: Color(0xFF2ECC71), size: 18),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_rounded, size: 13, color: AppTheme.textLight),
                          SizedBox(width: 5.w),
                          Text(appLang.translateDate(sym['date']), style: TextStyle(fontSize: 12.sp, color: AppTheme.textLight, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      if ((sym['notes'] ?? '').toString().isNotEmpty) ...[
                        SizedBox(height: 6.h),
                        Text(appLang.translateDynamic(sym['notes']), style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade700, height: 1.3)),
                      ],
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
    final topic = guide['topic'] ?? 'Genel';
    final isUrgent = topic == 'Acil Durumlar';
    final accent = isUrgent ? const Color(0xFFD32F2F) : const Color(0xFF2E7D32);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isUrgent ? Icons.warning_amber_rounded : Icons.health_and_safety_rounded,
              color: accent,
              size: 20,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    appLang.translateDynamic(topic),
                    style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold, color: accent),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  appLang.translateDynamic(guide['title']!),
                  style: TextStyle(fontSize: 14.5.sp, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                ),
                SizedBox(height: 4.h),
                Text(
                  appLang.translateDynamic(guide['desc']!),
                  style: TextStyle(fontSize: 12.5.sp, color: AppTheme.textLight, height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveSymptomAnalyzer(String petName, String petType) {
    final appLang = AppLanguage.of(context);
    final matches = SymptomAnalysisService.analyzeSymptoms(
      selectedIds: _selectedSymptomIds,
      petType: petType,
    );

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: const Color(0xFF2ECC71).withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: const Icon(Icons.fact_check_rounded, color: Color(0xFF1B5E20), size: 24),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLang.translateDynamic('Kapsamlı Hastalık & Reaksiyon Analizi'),
                      style: TextStyle(fontSize: 15.5.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '$petName ${appLang.translateDynamic('dostunuzda sorun gördüğünüz bölgenin penceresini açıp belirtileri seçin:')}',
                      style: TextStyle(fontSize: 11.5.sp, color: AppTheme.textLight),
                    ),
                  ],
                ),
              ),
              if (_selectedSymptomIds.isNotEmpty)
                TextButton(
                  onPressed: () => setState(() => _selectedSymptomIds.clear()),
                  child: Text(
                    appLang.translateDynamic('Temizle'),
                    style: TextStyle(color: Colors.red.shade600, fontWeight: FontWeight.bold, fontSize: 12.sp),
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          ...SymptomAnalysisService.symptomCategoryList.asMap().entries.map((entry) {
            final idx = entry.key;
            final meta = entry.value;
            final catOptions = SymptomAnalysisService.allSymptoms
                .where((s) => s.category == meta.name)
                .toList();
            final selectedInCat = catOptions.where((s) => _selectedSymptomIds.contains(s.id)).length;

            return Container(
              margin: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FBFD),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: selectedInCat > 0
                      ? meta.color.withValues(alpha: 0.55)
                      : Colors.grey.shade200,
                  width: selectedInCat > 0 ? 1.4 : 1.0,
                ),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  initiallyExpanded: idx == 0,
                  tilePadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
                  childrenPadding: EdgeInsets.only(left: 12.w, right: 12.w, bottom: 12.h),
                  leading: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: meta.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(meta.icon, color: meta.color, size: 20),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          appLang.translateDynamic(meta.name),
                          style: TextStyle(
                            fontSize: 13.5.sp,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ),
                      if (selectedInCat > 0)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D32),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            '$selectedInCat ${appLang.translateDynamic('seçili')}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 8.w,
                        runSpacing: 8.h,
                        children: catOptions.map((opt) {
                          final isSelected = _selectedSymptomIds.contains(opt.id);
                          return FilterChip(
                            avatar: Icon(
                              opt.icon,
                              size: 16,
                              color: isSelected ? Colors.white : meta.color,
                            ),
                            label: Text(
                              appLang.translateDynamic(opt.label),
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                color: isSelected ? Colors.white : AppTheme.textDark,
                              ),
                            ),
                            selected: isSelected,
                            selectedColor: const Color(0xFF2E7D32),
                            backgroundColor: Colors.white,
                            checkmarkColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                              side: BorderSide(
                                color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade300,
                              ),
                            ),
                            onSelected: (val) {
                              setState(() {
                                if (val) {
                                  _selectedSymptomIds.add(opt.id);
                                } else {
                                  _selectedSymptomIds.remove(opt.id);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          if (matches.isNotEmpty) ...[
            SizedBox(height: 16.h),
            Divider(color: Colors.grey.shade200),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${appLang.translateDynamic('Olası Durumlar & Yapmanız Gerekenler')} (${matches.length})',
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    '${_selectedSymptomIds.length} ${appLang.translateDynamic('belirti seçili')}',
                    style: TextStyle(fontSize: 10.5.sp, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            ...matches.map((entry) => _buildAnalysisResultCard(entry.key, petName)),
            SizedBox(height: 6.h),
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                appLang.translateDynamic('Not: Bu analiz ön bilgilendirme ve öğretme amaçlıdır, kesin teşhis için mutlaka veteriner hekiminize danışın.'),
                style: TextStyle(fontSize: 11.sp, color: Colors.grey.shade700, height: 1.35),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAnalysisResultCard(DiseaseConditionMatch match, String petName) {
    final appLang = AppLanguage.of(context);
    final selectedLabels = SymptomAnalysisService.allSymptoms
        .where((s) => _selectedSymptomIds.contains(s.id))
        .map((s) => s.label)
        .join(', ');
    final matchedSymptoms = SymptomAnalysisService.allSymptoms
        .where((s) => match.symptomIds.contains(s.id) && _selectedSymptomIds.contains(s.id))
        .map((s) => appLang.translateDynamic(s.label))
        .toList();

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: match.urgencyColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: match.urgencyColor.withValues(alpha: 0.35), width: 1.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: match.urgencyColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  appLang.translateDynamic(match.urgency),
                  style: TextStyle(color: Colors.white, fontSize: 10.sp, fontWeight: FontWeight.w900),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  appLang.translateDynamic(match.title),
                  style: TextStyle(fontSize: 13.5.sp, fontWeight: FontWeight.w900, color: AppTheme.textDark),
                ),
              ),
            ],
          ),
          if (matchedSymptoms.isNotEmpty) ...[
            SizedBox(height: 6.h),
            Text(
              '${appLang.translateDynamic('Eşleşen belirtiler')}: ${matchedSymptoms.join(', ')}',
              style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: match.urgencyColor),
            ),
          ],
          SizedBox(height: 8.h),
          Text(
            appLang.translateDynamic(match.summary),
            style: TextStyle(fontSize: 12.sp, color: AppTheme.textDark, height: 1.4),
          ),
          SizedBox(height: 8.h),
          ...match.whatToDo.map((step) => Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_rounded, color: Color(0xFF2E7D32), size: 15),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    appLang.translateDynamic(step),
                    style: TextStyle(fontSize: 11.5.sp, color: AppTheme.textDark, height: 1.35),
                  ),
                ),
              ],
            ),
          )),
          SizedBox(height: 6.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              '⚠️ ${appLang.translateDynamic('Asla Yapmayın:')} ${appLang.translateDynamic(match.neverDo)}',
              style: TextStyle(fontSize: 11.sp, color: Colors.red.shade900, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 8.h),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  final severity = match.urgency == 'ACİL' ? 'Yüksek' : 'Orta';
                  GlobalState.symptoms.putIfAbsent(petName, () => []);
                  GlobalState.symptoms[petName]!.insert(0, {
                    'title': match.title,
                    'date': appLang.translate('today'),
                    'severity': severity,
                    'notes': 'Seçilen belirtiler: $selectedLabels',
                    'color': match.urgencyColor,
                  });
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: const Color(0xFF1B5E20),
                    content: Text(appLang.translateDynamic('Analiz sonucu belirti takibinize kaydedildi.')),
                  ),
                );
                AdService.onActionCompleted();
              },
              icon: const Icon(Icons.bookmark_add_rounded, size: 16),
              label: Text(
                appLang.translateDynamic('Belirtilerime Kaydet'),
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidePetTabs() {
    final appLang = AppLanguage.of(context);
    final categories = ['Seçili Dost', 'Köpek', 'Kedi', 'Kuş', 'Tavşan', 'Hamster', 'Balık'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.map((cat) {
          final isSel = _guidePetTab == cat;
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
              selectedColor: const Color(0xFF2ECC71),
              backgroundColor: Colors.white,
              onSelected: (s) {
                if (s) setState(() => _guidePetTab = cat);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGuideTopicTabs() {
    final appLang = AppLanguage.of(context);
    const topics = ['Tümü', 'Acil Durumlar', 'Sindirim', 'Solunum', 'Deri & Tüy', 'İdrar & Böbrek'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: topics.map((t) {
          final isSel = _guideTopicTab == t;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: ChoiceChip(
              label: Text(
                appLang.translateDynamic(t),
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
                if (s) setState(() => _guideTopicTab = t);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
