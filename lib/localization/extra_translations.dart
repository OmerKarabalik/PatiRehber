import 'content_translations.dart';

/// Çeviri haritası: Yeni eklenen Hastalık Analizi, Beslenme Rehberi, Aşı Rehberi,
/// Davranış detayları ve PDF PRO bilgilendirmeleri için çoklu dil desteği.
class ExtraTranslations {
  static String? lookup(String key, String lang) {
    final entry = _data[key];
    if (entry != null) return entry[lang] ?? entry['en'];
    return ContentTranslations.lookup(key, lang);
  }

  static const Map<String, Map<String, String>> _data = {
    // --- Hastalık Analizi UI & Kategoriler ---
    'Kapsamlı Hastalık & Reaksiyon Analizi': {
      'en': 'Comprehensive Symptom & Disease Analysis',
      'de': 'Umfassende Symptom- & Krankheitsanalyse',
      'fr': 'Analyse complète des symptômes et maladies',
      'es': 'Análisis integral de síntomas y enfermedades',
      'it': 'Analisi completa dei sintomi e malattie',
      'ru': 'Комплексный анализ симптомов и болезней',
    },
    'Temizle': {
      'en': 'Clear', 'de': 'Leeren', 'fr': 'Effacer', 'es': 'Limpiar', 'it': 'Cancella', 'ru': 'Очистить',
    },
    'seçili': {
      'en': 'selected', 'de': 'ausgewählt', 'fr': 'sélectionné(s)', 'es': 'seleccionado(s)', 'it': 'selezionato/i', 'ru': 'выбрано',
    },
    'belirti seçili': {
      'en': 'symptoms selected', 'de': 'Symptome gewählt', 'fr': 'symptômes choisis', 'es': 'síntomas elegidos', 'it': 'sintomi scelti', 'ru': 'симптомов выбрано',
    },
    'Eşleşen belirtiler': {
      'en': 'Matching symptoms', 'de': 'Passende Symptome', 'fr': 'Symptômes correspondants', 'es': 'Síntomas coincidentes', 'it': 'Sintomi corrispondenti', 'ru': 'Совпадающие симптомы',
    },
    'Asla Yapmayın:': {
      'en': 'Never Do:', 'de': 'Niemals tun:', 'fr': 'À ne jamais faire :', 'es': 'Nunca hagas:', 'it': 'Non fare mai:', 'ru': 'Никогда не делайте:',
    },
    'Belirtilerime Kaydet': {
      'en': 'Save to My Symptoms', 'de': 'Zu Symptomen speichern', 'fr': 'Enregistrer dans mes symptômes', 'es': 'Guardar en mis síntomas', 'it': 'Salva nei miei sintomi', 'ru': 'Сохранить в симптомы',
    },
    'Analiz sonucu belirti takibinize kaydedildi.': {
      'en': 'Analysis result saved to your symptom tracker.',
      'de': 'Analyseergebnis wurde im Symptom-Tracker gespeichert.',
      'fr': 'Le résultat a été enregistré dans votre suivi.',
      'es': 'El resultado se guardó en tu registro de síntomas.',
      'it': 'Risultato salvato nel registro dei sintomi.',
      'ru': 'Результат анализа сохранён в журнал симптомов.',
    },
    'Not: Bu analiz ön bilgilendirme ve öğretme amaçlıdır, kesin teşhis için mutlaka veteriner hekiminize danışın.': {
      'en': 'Note: This analysis is for informational and educational purposes only; always consult your veterinarian for a definitive diagnosis.',
      'de': 'Hinweis: Diese Analyse dient nur zur Erstinformation. Konsultieren Sie immer einen Tierarzt.',
      'fr': 'Note : Cette analyse est informative ; consultez toujours un vétérinaire pour un diagnostic.',
      'es': 'Nota: Este análisis es informativo; consulta siempre a tu veterinario para un diagnóstico.',
      'it': 'Nota: Questa analisi è informativa; consulta sempre un veterinario per la diagnosi.',
      'ru': 'Примечание: анализ носит ознакомительный характер; для точного диагноза обратитесь к ветеринару.',
    },
    'Hayvan türüne ve konuya göre hastalık belirtilerini öğrenin.': {
      'en': 'Learn disease symptoms by pet type and topic.',
      'de': 'Lernen Sie Krankheitssymptome nach Tierart und Thema.',
      'fr': 'Découvrez les symptômes par espèce et sujet.',
      'es': 'Aprende los síntomas según la especie y el tema.',
      'it': 'Scopri i sintomi per specie e argomento.',
      'ru': 'Изучайте симптомы болезней по виду питомца и теме.',
    },
    'ACİL': {
      'en': 'URGENT', 'de': 'NOTFALL', 'fr': 'URGENT', 'es': 'URGENTE', 'it': 'URGENTE', 'ru': 'СРОЧНО',
    },
    'KONTROL': {
      'en': 'VET CHECK', 'de': 'TIERARZT', 'fr': 'CONTRÔLE', 'es': 'REVISIÓN', 'it': 'CONTROLLO', 'ru': 'ОСМОТР',
    },
    'Sindirim & Mide': {
      'en': 'Digestion & Stomach', 'de': 'Verdauung & Magen', 'fr': 'Digestion & Estomac', 'es': 'Digestión y Estómago', 'it': 'Digestione e Stomaco', 'ru': 'Пищеварение и желудок',
    },
    'Solunum & Boğaz': {
      'en': 'Breathing & Throat', 'de': 'Atmung & Hals', 'fr': 'Respiration & Gorge', 'es': 'Respiración y Garganta', 'it': 'Respirazione e Gola', 'ru': 'Дыхание и горло',
    },
    'Göz, Kulak & Ağız': {
      'en': 'Eyes, Ears & Mouth', 'de': 'Augen, Ohren & Maul', 'fr': 'Yeux, Oreilles & Bouche', 'es': 'Ojos, Oídos y Boca', 'it': 'Occhi, Orecchie e Bocca', 'ru': 'Глаза, уши и рот',
    },
    'Deri, Tüy & Şişlik': {
      'en': 'Skin, Fur & Swelling', 'de': 'Haut, Fell & Schwellung', 'fr': 'Peau, Pelage & Gonflement', 'es': 'Piel, Pelaje e Hinchazón', 'it': 'Pelle, Pelo e Gonfiore', 'ru': 'Кожа, шерсть и отёк',
    },
    'İdrar, Böbrek & Ateş': {
      'en': 'Urinary, Kidney & Fever', 'de': 'Harnwege, Niere & Fieber', 'fr': 'Urinaire, Reins & Fièvre', 'es': 'Orina, Riñón y Fiebre', 'it': 'Urina, Reni e Febbre', 'ru': 'Моча, почки и жар',
    },
    'Hareket, Eklem & Sinir': {
      'en': 'Movement, Joints & Nerves', 'de': 'Bewegung, Gelenke & Nerven', 'fr': 'Mouvement, Articulations & Nerfs', 'es': 'Movimiento, Articulaciones y Nervios', 'it': 'Movimento, Articolazioni e Nervi', 'ru': 'Движение, суставы и нервы',
    },
    'Kuş, Kemirgen & Balık Özel': {
      'en': 'Bird, Rodent & Fish Specific', 'de': 'Vogel-, Nager- & Fisch-Spezial', 'fr': 'Spécial Oiseaux, Rongeurs & Poissons', 'es': 'Especial Aves, Roedores y Peces', 'it': 'Speciale Uccelli, Roditori e Pesci', 'ru': 'Птицы, грызуны и рыбы',
    },
    'Acil Durumlar': {
      'en': 'Emergencies', 'de': 'Notfälle', 'fr': 'Urgences', 'es': 'Emergencias', 'it': 'Emergenze', 'ru': 'Экстренные случаи',
    },
    'Sindirim': {
      'en': 'Digestion', 'de': 'Verdauung', 'fr': 'Digestion', 'es': 'Digestión', 'it': 'Digestione', 'ru': 'Пищеварение',
    },
    'Solunum': {
      'en': 'Respiration', 'de': 'Atmung', 'fr': 'Respiration', 'es': 'Respiración', 'it': 'Respirazione', 'ru': 'Дыхание',
    },
    'Deri & Tüy': {
      'en': 'Skin & Coat', 'de': 'Haut & Fell', 'fr': 'Peau & Pelage', 'es': 'Piel y Pelaje', 'it': 'Pelle e Pelo', 'ru': 'Кожа и шерсть',
    },
    'İdrar & Böbrek': {
      'en': 'Urinary & Kidney', 'de': 'Harnwege & Niere', 'fr': 'Urinaire & Reins', 'es': 'Orina y Riñón', 'it': 'Urina e Reni', 'ru': 'Моча и почки',
    },

    // --- 27 Belirti Seçenekleri ---
    'Kusma': {
      'en': 'Vomiting', 'de': 'Erbrechen', 'fr': 'Vomissements', 'es': 'Vómitos', 'it': 'Vomito', 'ru': 'Рвота',
    },
    'İshal / Sulu Dışkı': {
      'en': 'Diarrhea / Watery Stool', 'de': 'Durchfall', 'fr': 'Diarrhée', 'es': 'Diarrea', 'it': 'Diarrea', 'ru': 'Диарея / Жидкий стул',
    },
    'Kanlı / Siyah Dışkı': {
      'en': 'Bloody / Black Stool', 'de': 'Blutiger / Schwarzer Kot', 'fr': 'Selles sanglantes / noires', 'es': 'Heces con sangre / negras', 'it': 'Feci con sangue / nere', 'ru': 'Кровавый / чёрный стул',
    },
    'Kabızlık / Dışkılayamama': {
      'en': 'Constipation / No Stool', 'de': 'Verstopfung', 'fr': 'Constipation', 'es': 'Estreñimiento', 'it': 'Stitichezza', 'ru': 'Запор',
    },
    'İştahsızlık (24+ saat)': {
      'en': 'Loss of Appetite (24h+)', 'de': 'Appetitlosigkeit (24+ Std.)', 'fr': 'Perte d\'appétit (24h+)', 'es': 'Falta de apetito (24h+)', 'it': 'Inappetenza (24h+)', 'ru': 'Потеря аппетита (24+ ч)',
    },
    'Karın Şişliği / Sertliği': {
      'en': 'Bloated / Hard Abdomen', 'de': 'Aufgeblähter / Harter Bauch', 'fr': 'Ventre gonflé / dur', 'es': 'Abdomen hinchado / duro', 'it': 'Addome gonfio / duro', 'ru': 'Вздутый / твёрдый живот',
    },
    'Öksürük / Öğürme': {
      'en': 'Coughing / Gagging', 'de': 'Husten / Würgen', 'fr': 'Toux / Haut-le-cœur', 'es': 'Tos / Arcadas', 'it': 'Tosse / Conati', 'ru': 'Кашель / Позывы к рвоте',
    },
    'Hapşırma / Burun Akıntısı': {
      'en': 'Sneezing / Nasal Discharge', 'de': 'Niesen / Nasenausfluss', 'fr': 'Éternuements / Écoulement nasal', 'es': 'Estornudos / Secreción nasal', 'it': 'Starnuti / Scolo nasale', 'ru': 'Чихание / Выделения из носа',
    },
    'Zor / Hızlı Nefes Alma': {
      'en': 'Labored / Rapid Breathing', 'de': 'Atemnot / Schnelles Atmen', 'fr': 'Respiration difficile / rapide', 'es': 'Respiración difícil / rápida', 'it': 'Respiro affannoso / rapido', 'ru': 'Затруднённое / частое дыхание',
    },
    'Göz Akıntısı / Kızarıklık': {
      'en': 'Eye Discharge / Redness', 'de': 'Augenausfluss / Rötung', 'fr': 'Écoulement oculaire / Rougeur', 'es': 'Secreción ocular / Enrojecimiento', 'it': 'Scolo oculare / Rossore', 'ru': 'Выделения / Покраснение глаз',
    },
    'Gözde Bulanıklık / Şişlik': {
      'en': 'Cloudy / Swollen Eye', 'de': 'Trübes / Geschwollenes Auge', 'fr': 'Œil trouble / gonflé', 'es': 'Ojo nublado / hinchado', 'it': 'Occhio opaco / gonfio', 'ru': 'Помутнение / Отёк глаза',
    },
    'Kulak Kaşıma / Kötü Koku': {
      'en': 'Ear Scratching / Bad Odor', 'de': 'Ohrenkratzen / Übler Geruch', 'fr': 'Grattage d\'oreille / Mauvaise odeur', 'es': 'Rascarse el oído / Mal olor', 'it': 'Grattamento orecchie / Cattivo odore', 'ru': 'Чешет уши / Неприятный запах',
    },
    'Aşırı Salya / Yutkunma': {
      'en': 'Excessive Drooling', 'de': 'Übermäßiges Speicheln', 'fr': 'Salivation excessive', 'es': 'Babeo excesivo', 'it': 'Salivazione eccessiva', 'ru': 'Обильное слюнотечение',
    },
    'Kötü Ağız Kokusu / Diş Eti': {
      'en': 'Bad Breath / Gum Issues', 'de': 'Mundgeruch / Zahnfleisch', 'fr': 'Mauvaise haleine / Gencives', 'es': 'Mal aliento / Encías', 'it': 'Alito cattivo / Gengive', 'ru': 'Запах изо рта / Дёсны',
    },
    'Yoğun Kaşıntı / Tüy Dökme': {
      'en': 'Intense Itching / Hair Loss', 'de': 'Starker Juckreiz / Haarausfall', 'fr': 'Démangeaisons / Perte de poils', 'es': 'Picazón intensa / Caída de pelo', 'it': 'Prurito intenso / Perdita di pelo', 'ru': 'Сильный зуд / Выпадение шерсти',
    },
    'Deride Yara / Kabuk / Kızarıklık': {
      'en': 'Skin Sores / Crusts / Redness', 'de': 'Hautwunden / Krusten / Rötung', 'fr': 'Plaies / Croûtes / Rougeurs', 'es': 'Heridas / Costras / Rojez', 'it': 'Ferite / Croste / Rossore', 'ru': 'Ранки / Корки / Покраснение кожи',
    },
    'Yüzde / Vücutta Ani Şişlik': {
      'en': 'Sudden Facial / Body Swelling', 'de': 'Plötzliche Schwellung', 'fr': 'Gonflement soudain', 'es': 'Hinchazón repentina', 'it': 'Gonfiore improvviso', 'ru': 'Внезапный отёк лица / тела',
    },
    'Çok Su İçme / Çok İdrar': {
      'en': 'Excessive Thirst & Urination', 'de': 'Viel Trinken & Urinieren', 'fr': 'Soif et miction excessives', 'es': 'Mucha sed y orina', 'it': 'Sete e minzione eccessive', 'ru': 'Сильная жажда и мочеиспускание',
    },
    'İdrarda Zorlanma / Kan': {
      'en': 'Straining / Blood in Urine', 'de': 'Harnbeschwerden / Blut im Urin', 'fr': 'Difficulté à uriner / Sang', 'es': 'Dificultad / Sangre al orinar', 'it': 'Difficoltà / Sangue nelle urine', 'ru': 'Затруднённое мочеиспускание / Кровь',
    },
    'Yüksek Ateş / Titreme': {
      'en': 'High Fever / Shivering', 'de': 'Hohes Fieber / Zittern', 'fr': 'Forte fièvre / Frissons', 'es': 'Fiebre alta / Temblores', 'it': 'Febbre alta / Brividi', 'ru': 'Высокая температура / Дрожь',
    },
    'Topallama / Dokununca Ağrı': {
      'en': 'Limping / Pain on Touch', 'de': 'Humpeln / Schmerz bei Berührung', 'fr': 'Boiterie / Douleur au toucher', 'es': 'Cojera / Dolor al tacto', 'it': 'Zoppia / Dolore al tatto', 'ru': 'Хромота / Боль при касании',
    },
    'Aşırı Halsizlik / Saklanma': {
      'en': 'Extreme Lethargy / Hiding', 'de': 'Starke Schwäche / Verstecken', 'fr': 'Léthargie / Isolement', 'es': 'Letargo extremo / Esconderse', 'it': 'Letargia estrema / Isolamento', 'ru': 'Сильная вялость / Прячется',
    },
    'Denge Kaybı / Nöbet / Bayılma': {
      'en': 'Loss of Balance / Seizure', 'de': 'Gleichgewichtsverlust / Krampf', 'fr': 'Perte d\'équilibre / Convulsion', 'es': 'Pérdida de equilibrio / Convulsión', 'it': 'Perdita di equilibrio / Convulsioni', 'ru': 'Потеря равновесия / Судороги',
    },
    'Tüy Kabartma / Kafes Dibinde Durma': {
      'en': 'Fluffed Feathers / Cage Bottom', 'de': 'Aufgeplustert / Käfigboden', 'fr': 'Plumes gonflées / Fond de cage', 'es': 'Plumas erizadas / Fondo de jaula', 'it': 'Piume gonfie / Fondo gabbia', 'ru': 'Нахохлился / На дне клетки',
    },
    'Yanak / Çene Şişliği (Kemirgen)': {
      'en': 'Cheek / Jaw Swelling (Rodent)', 'de': 'Backen- / Kieferschwellung', 'fr': 'Gonflement joue / mâchoire', 'es': 'Hinchazón de mejilla / mandíbula', 'it': 'Gonfiore guancia / mascella', 'ru': 'Отёк щеки / челюсти (грызун)',
    },
    'Beyaz Benek / Yüzgeç Erimesi (Balık)': {
      'en': 'White Spots / Fin Rot (Fish)', 'de': 'Weißpünktchen / Flossenfäule', 'fr': 'Points blancs / Pourriture nageoires', 'es': 'Punto blanco / Aletas deshilachadas', 'it': 'Puntini bianchi / Corrosione pinne', 'ru': 'Белые точки / Плавниковая гниль',
    },
    'Su Yüzeyinde Nefes / Ters Yüzme': {
      'en': 'Gasping at Surface / Upside Down', 'de': 'Luftholen Oberfläche / Seitenschwimmen', 'fr': 'Pipe à la surface / Nage inversée', 'es': 'Boqueo en superficie / Nado invertido', 'it': 'Boccheggia in superficie / Nuoto anomalo', 'ru': 'Глотает воздух / Плавает на боку',
    },

    // --- Beslenme Rehberi UI ---
    'Ne Yedirelim? Pratik Beslenme Rehberi': {
      'en': 'What to Feed? Practical Feeding Guide',
      'de': 'Was füttern? Praktischer Ernährungsratgeber',
      'fr': 'Que donner à manger ? Guide pratique',
      'es': '¿Qué dar de comer? Guía práctica',
      'it': 'Cosa dare da mangiare? Guida pratica',
      'ru': 'Чем кормить? Практическое руководство',
    },
    'Tümü': {
      'en': 'All', 'de': 'Alle', 'fr': 'Tous', 'es': 'Todos', 'it': 'Tutti', 'ru': 'Все',
    },
    'Ana Öğün': {
      'en': 'Main Meal', 'de': 'Hauptmahlzeit', 'fr': 'Repas principal', 'es': 'Comida principal', 'it': 'Pasto principale', 'ru': 'Основной корм',
    },
    'Ev Yapımı Doğal': {
      'en': 'Homemade Natural', 'de': 'Hausgemacht & Natur', 'fr': 'Fait maison', 'es': 'Casero y Natural', 'it': 'Fatto in casa', 'ru': 'Домашняя еда',
    },
    'Sebze & Meyve': {
      'en': 'Veggies & Fruit', 'de': 'Gemüse & Obst', 'fr': 'Légumes & Fruits', 'es': 'Verduras y Frutas', 'it': 'Verdura e Frutta', 'ru': 'Овощи и фрукты',
    },
    'Ödül & Takviye': {
      'en': 'Treats & Supplements', 'de': 'Leckerlis & Zusätze', 'fr': 'Friandises & Compléments', 'es': 'Premios y Suplementos', 'it': 'Premi e Integratori', 'ru': 'Лакомства и добавки',
    },
    'Yaşa Göre': {
      'en': 'By Age', 'de': 'Nach Alter', 'fr': 'Selon l\'âge', 'es': 'Según la edad', 'it': 'Per età', 'ru': 'По возрасту',
    },
    'Nasıl Yedirilir:': {
      'en': 'How to Feed:', 'de': 'Zubereitung:', 'fr': 'Comment donner :', 'es': 'Cómo prepararlo:', 'it': 'Come servirlo:', 'ru': 'Как давать:',
    },
    'Miktar & Sıklık:': {
      'en': 'Amount & Frequency:', 'de': 'Menge & Häufigkeit:', 'fr': 'Quantité & Fréquence :', 'es': 'Cantidad y Frecuencia:', 'it': 'Quantità e Frequenza:', 'ru': 'Количество и частота:',
    },
    'Neden Faydalı:': {
      'en': 'Why Beneficial:', 'de': 'Vorteile:', 'fr': 'Bienfaits :', 'es': 'Beneficios:', 'it': 'Benefici:', 'ru': 'Польза:',
    },

    // --- Aşı Rehberi UI ---
    'Aşı & Parazit Öğretici Rehberi': {
      'en': 'Vaccine & Parasite Educational Guide',
      'de': 'Impf- & Parasiten-Ratgeber',
      'fr': 'Guide éducatif vaccins & parasites',
      'es': 'Guía educativa de vacunas y parásitos',
      'it': 'Guida educativa vaccini e parassiti',
      'ru': 'Справочник по вакцинам и паразитам',
    },
    'Yavru Dönemi': {
      'en': 'Puppy/Kitten Stage', 'de': 'Welpen-/Kittenzeit', 'fr': 'Période juvénile', 'es': 'Etapa cachorro', 'it': 'Età cucciolo', 'ru': 'Малыши',
    },
    'Yıllık Tekrar': {
      'en': 'Annual Booster', 'de': 'Jährliche Auffrischung', 'fr': 'Rappel annuel', 'es': 'Refuerzo anual', 'it': 'Richiamo annuale', 'ru': 'Ежегодно',
    },
    'Parazit (İç-Dış)': {
      'en': 'Parasites (In/Out)', 'de': 'Parasiten (Innen/Außen)', 'fr': 'Parasites (Int/Ext)', 'es': 'Parásitos (Int/Ext)', 'it': 'Parassiti (Int/Est)', 'ru': 'Паразиты',
    },
    'Aşı Kuralları': {
      'en': 'Vaccine Rules', 'de': 'Impfregeln', 'fr': 'Règles de vaccination', 'es': 'Reglas de vacunación', 'it': 'Regole sui vaccini', 'ru': 'Правила вакцинации',
    },
    'Ne Zaman:': {
      'en': 'When:', 'de': 'Wann:', 'fr': 'Quand :', 'es': 'Cuándo:', 'it': 'Quando:', 'ru': 'Когда:',
    },
    'Neden Önemli:': {
      'en': 'Why Important:', 'de': 'Warum wichtig:', 'fr': 'Pourquoi important :', 'es': 'Por qué importa:', 'it': 'Perché è importante:', 'ru': 'Почему важно:',
    },
    'Bakıcı İpucu:': {
      'en': 'Caregiver Tip:', 'de': 'Pflegetipp:', 'fr': 'Conseil :', 'es': 'Consejo:', 'it': 'Consiglio:', 'ru': 'Совет владельцу:',
    },
    'Takvimde Ekli': {
      'en': 'In Schedule', 'de': 'Im Kalender', 'fr': 'Dans le calendrier', 'es': 'En calendario', 'it': 'In calendario', 'ru': 'В календаре',
    },
    'Takvimime Ekle': {
      'en': 'Add to Schedule', 'de': 'Zum Kalender hinzufügen', 'fr': 'Ajouter au calendrier', 'es': 'Añadir al calendario', 'it': 'Aggiungi al calendario', 'ru': 'Добавить в календарь',
    },
    'Harika! Bu tür için tüm temel aşı ve parazitler takviminizde kayıtlı.': {
      'en': 'Great! All core vaccines and parasite treatments for this pet are in your schedule.',
      'de': 'Super! Alle wichtigen Impfungen und Parasitenbehandlungen sind eingetragen.',
      'fr': 'Super ! Tous les vaccins et traitements essentiels sont enregistrés.',
      'es': '¡Genial! Todas las vacunas y antiparasitarios básicos están registrados.',
      'it': 'Ottimo! Tutti i vaccini e antiparassitari principali sono in calendario.',
      'ru': 'Отлично! Все основные прививки и обработки уже в вашем календаре.',
    },
    'Aşağıdaki eksik temel aşıları tek dokunuşla takviminize ekleyebilirsiniz.': {
      'en': 'You can add the missing core vaccines below to your schedule with one tap.',
      'de': 'Fehlende Grundimpfungen können Sie unten mit einem Tipp hinzufügen.',
      'fr': 'Ajoutez les vaccins manquants ci-dessous en un seul clic.',
      'es': 'Puedes añadir las vacunas faltantes abajo con un solo toque.',
      'it': 'Puoi aggiungere i vaccini mancanti qui sotto con un solo tocco.',
      'ru': 'Вы можете добавить недостающие прививки ниже одним касанием.',
    },

    // --- Davranış Rehberi Ek Başlıklar ---
    'İletişim': {
      'en': 'Communication', 'de': 'Kommunikation', 'fr': 'Communication', 'es': 'Comunicación', 'it': 'Comunicazione', 'ru': 'Общение',
    },
    'Alışkanlık': {
      'en': 'Habits', 'de': 'Gewohnheiten', 'fr': 'Habitudes', 'es': 'Hábitos', 'it': 'Abitudini', 'ru': 'Привычки',
    },
    'Stres & Korku': {
      'en': 'Stress & Fear', 'de': 'Stress & Angst', 'fr': 'Stress & Peur', 'es': 'Estrés y Miedo', 'it': 'Stress e Paura', 'ru': 'Стресс и страх',
    },
    'Tuvalet & Düzen': {
      'en': 'Potty & Routine', 'de': 'Stubenreinheit & Routine', 'fr': 'Propreté & Routine', 'es': 'Higiene y Rutina', 'it': 'Igiene e Routine', 'ru': 'Туалет и режим',
    },
    'Sağlık & Uyarı': {
      'en': 'Health & Warning', 'de': 'Gesundheit & Warnung', 'fr': 'Santé & Alerte', 'es': 'Salud y Alerta', 'it': 'Salute e Avvisi', 'ru': 'Здоровье и тревога',
    },
    'Adım Adım Ne Yapmalısınız?': {
      'en': 'What Should You Do Step by Step?',
      'de': 'Was sollten Sie Schritt für Schritt tun?',
      'fr': 'Que faire étape par étape ?',
      'es': '¿Qué hacer paso a paso?',
      'it': 'Cosa fare passo dopo passo?',
      'ru': 'Что делать шаг за шагом?',
    },

    // --- PDF PatiPlus PRO Kutusu ---
    'PatiPlus PRO ile Beklemeden & Reklamsız Açın': {
      'en': 'Open Instantly & Ad-Free with PatiPlus PRO',
      'de': 'Sofort & werbefrei öffnen mit PatiPlus PRO',
      'fr': 'Ouvrir sans attente ni pub avec PatiPlus PRO',
      'es': 'Abre al instante y sin anuncios con PatiPlus PRO',
      'it': 'Apri subito e senza pubblicità con PatiPlus PRO',
      'ru': 'Открывайте мгновенно и без рекламы с PatiPlus PRO',
    },
    '• Tek seferlik ödeme ile tüm uygulama içi reklamlar ömür boyu kalkar.\n• Tüm evcil dostlarınız için PDF sağlık pasaportlarını video izlemeden anında oluşturursunuz.': {
      'en': '• One-time purchase removes all ads across the app forever.\n• Generate PDF health passports for all your pets instantly without watching videos.',
      'de': '• Einmaliger Kauf entfernt alle Werbeanzeigen dauerhaft.\n• Erstellen Sie PDF-Gesundheitspässe für alle Haustiere sofort ohne Videos.',
      'fr': '• Achat unique : supprime toutes les publicités à vie.\n• Générez les passeports PDF de tous vos animaux instantanément sans vidéo.',
      'es': '• Compra única: elimina todos los anuncios para siempre.\n• Genera pasaportes PDF de salud al instante sin ver videos.',
      'it': '• Acquisto unico: rimuove tutta la pubblicità per sempre.\n• Genera passaporti sanitari in PDF subito senza video.',
      'ru': '• Разовая покупка навсегда убирает всю рекламу в приложении.\n• Создавайте PDF-паспорта здоровья для всех питомцев мгновенно и без видео.',
    },
    'PatiPlus PRO\'ya Geç': {
      'en': 'Upgrade to PatiPlus PRO', 'de': 'Auf PatiPlus PRO upgraden', 'fr': 'Passer à PatiPlus PRO', 'es': 'Pasar a PatiPlus PRO', 'it': 'Passa a PatiPlus PRO', 'ru': 'Перейти на PatiPlus PRO',
    },
    'Ömür Boyu': {
      'en': 'Lifetime', 'de': 'Lebenslang', 'fr': 'À vie', 'es': 'De por vida', 'it': 'A vita', 'ru': 'Навсегда',
    },
    'dostunuzda sorun gördüğünüz bölgenin penceresini açıp belirtileri seçin:': {
      'en': '— open the section where you notice an issue and select symptoms:',
      'de': '— öffnen Sie den betroffenen Bereich und wählen Sie Symptome:',
      'fr': '— ouvrez la section concernée et sélectionnez les symptômes :',
      'es': '— abre la sección con problemas y selecciona los síntomas:',
      'it': '— apri la sezione interessata e seleziona i sintomi:',
      'ru': '— откройте нужный раздел и выберите симптомы:',
    },
    'Olası Durumlar & Yapmanız Gerekenler': {
      'en': 'Possible Conditions & What to Do',
      'de': 'Mögliche Ursachen & Maßnahmen',
      'fr': 'Conditions possibles et actions',
      'es': 'Posibles afecciones y qué hacer',
      'it': 'Possibili condizioni e cosa fare',
      'ru': 'Возможные состояния и действия',
    },
    'Aşı Kontrol Özeti': {
      'en': 'Vaccine Check Summary', 'de': 'Impf-Check-Übersicht', 'fr': 'Résumé des vaccins', 'es': 'Resumen de vacunas', 'it': 'Riepilogo vaccini', 'ru': 'Сводка по прививкам',
    },
    'Takvimde': {
      'en': 'In Schedule', 'de': 'Im Plan', 'fr': 'Planifié', 'es': 'En agenda', 'it': 'In agenda', 'ru': 'В графике',
    },
    'için çeşit çeşit tarif, porsiyon ve yedirme rehberi': {
      'en': '— recipes, portions & practical feeding guide',
      'de': '— Rezepte, Portionen & praktischer Fütterungsratgeber',
      'fr': '— recettes, portions et guide pratique',
      'es': '— recetas, porciones y guía práctica',
      'it': '— ricette, porzioni e guida pratica',
      'ru': '— рецепты, порции и руководство по кормлению',
    },
    'için hangi aşı ne zaman yapılır, neden önemlidir?': {
      'en': '— when each vaccine is due and why it matters',
      'de': '— wann welche Impfung fällig ist und warum',
      'fr': '— quand faire chaque vaccin et pourquoi',
      'es': '— cuándo toca cada vacuna y por qué importa',
      'it': '— quando fare ogni vaccino e perché conta',
      'ru': '— когда и зачем нужна каждая прививка',
    },
    'Kısa video reklam hazırlanıyor...': {
      'en': 'Preparing short video ad...', 'de': 'Kurzes Werbevideo wird geladen...', 'fr': 'Préparation de la courte vidéo...', 'es': 'Preparando video corto...', 'it': 'Preparazione breve video...', 'ru': 'Загрузка короткого видео...',
    },
    'Video reklam şu anda yüklenemedi. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.': {
      'en': 'Video ad could not be loaded right now. Please check your internet connection and try again.',
      'de': 'Werbevideo konnte nicht geladen werden. Bitte Internetverbindung prüfen.',
      'fr': 'La vidéo n\'a pas pu être chargée. Vérifiez votre connexion internet.',
      'es': 'No se pudo cargar el video. Revisa tu conexión a internet e inténtalo de nuevo.',
      'it': 'Impossibile caricare il video. Controlla la connessione internet e riprova.',
      'ru': 'Не удалось загрузить видео. Проверьте подключение к интернету и повторите попытку.',
    },

    // --- Sayfa Kullanım Rehberleri (PageGuideButton) ---
    'Sayfa Kullanım Rehberi': {
      'en': 'Page Usage Guide', 'de': 'Seitenanleitung', 'fr': 'Guide de la page', 'es': 'Guía de la página', 'it': 'Guida della pagina', 'ru': 'Инструкция к разделу',
    },
    'Anladım, Teşekkürler!': {
      'en': 'Got It, Thanks!', 'de': 'Verstanden, danke!', 'fr': 'Compris, merci !', 'es': '¡Entendido, gracias!', 'it': 'Capito, grazie!', 'ru': 'Понятно, спасибо!',
    },
    'Ana Sayfa Nasıl Kullanılır?': {
      'en': 'How to Use Home?', 'de': 'Startseite nutzen', 'fr': 'Utiliser l\'accueil', 'es': 'Cómo usar el Inicio', 'it': 'Come usare la Home', 'ru': 'Как пользоваться главной',
    },
    'Evcil dostunuzun tüm bakım, sağlık, beslenme ve eğitim araçlarına tek yerden hızla ulaşabilirsiniz.': {
      'en': 'Access all care, health, nutrition, and training tools for your pet from one place.',
      'de': 'Greifen Sie auf alle Pflege-, Gesundheits-, Ernährungs- und Trainingstools an einem Ort zu.',
      'fr': 'Accédez à tous les outils de soin, santé, nutrition et éducation en un seul endroit.',
      'es': 'Accede a todas las herramientas de cuidado, salud, nutrición y educación desde un solo lugar.',
      'it': 'Accedi a tutti gli strumenti di cura, salute, nutrizione ed educazione da un unico posto.',
      'ru': 'Все инструменты по уходу, здоровью, питанию и обучению питомца в одном месте.',
    },
    'Üstteki arama çubuğuna merak ettiğiniz konuyu yazarak doğrudan ilgili rehbere gidin.': {
      'en': 'Type any topic into the search bar at the top to jump straight to the right guide.',
      'de': 'Geben Sie ein Thema in die Suchleiste ein, um direkt zum passenden Ratgeber zu gelangen.',
      'fr': 'Tapez un sujet dans la barre de recherche en haut pour accéder au guide.',
      'es': 'Escribe cualquier tema en la barra de búsqueda superior para ir directo a la guía.',
      'it': 'Scrivi un argomento nella barra di ricerca in alto per andare alla guida.',
      'ru': 'Введите любую тему в строку поиска наверху для быстрого перехода к совету.',
    },
    'Ortadaki 6 renkli karttan Sağlık, Beslenme, Bakım, Eğitim, Davranış veya Bakıcı alanını açın.': {
      'en': 'Tap any of the 6 colorful cards for Health, Nutrition, Care, Training, Behavior, or Sitters.',
      'de': 'Tippen Sie auf eine der 6 Karten für Gesundheit, Ernährung, Pflege, Training, Verhalten oder Sitter.',
      'fr': 'Ouvrez l\'une des 6 cartes colorées : Santé, Nutrition, Soin, Éducation, Comportement ou Pet-sitters.',
      'es': 'Toca cualquiera de las 6 tarjetas: Salud, Nutrición, Cuidado, Educación, Comportamiento o Cuidadores.',
      'it': 'Tocca una delle 6 schede: Salute, Nutrizione, Cura, Educazione, Comportamento o Pet-sitter.',
      'ru': 'Откройте любую из 6 карточек: Здоровье, Питание, Уход, Обучение, Поведение или Ситтеры.',
    },
    'Alttaki menünün ortasındaki yeşil (+) butonuyla hızlıca aşı, randevu veya PDF pasaport oluşturun.': {
      'en': 'Use the green (+) button in the bottom bar to quickly add vaccines, appointments, or PDF passports.',
      'de': 'Nutzen Sie den grünen (+)-Button unten für Impfungen, Termine oder PDF-Pässe.',
      'fr': 'Utilisez le bouton vert (+) en bas pour ajouter rapidement vaccins, rendez-vous ou passeport PDF.',
      'es': 'Usa el botón verde (+) inferior para añadir vacunas, citas o pasaporte PDF rápido.',
      'it': 'Usa il pulsante verde (+) in basso per aggiungere vaccini, visite o passaporto PDF.',
      'ru': 'Нажмите зелёную кнопку (+) внизу, чтобы быстро добавить прививку, визит или PDF-паспорт.',
    },
    'Alt menüdeki sekmelerle dostunuzun profiline, hatırlatıcılara ve dil ayarlarına anında geçebilirsiniz.': {
      'en': 'Switch instantly to your pet profile, reminders, and language settings from the bottom tabs.',
      'de': 'Wechseln Sie über die unteren Tabs sofort zu Tierprofil, Erinnerungen und Sprache.',
      'fr': 'Passez instantanément au profil, aux rappels et aux langues via les onglets du bas.',
      'es': 'Cambia al instante al perfil de tu mascota, recordatorios e idioma desde abajo.',
      'it': 'Passa subito al profilo, ai promemoria e alla lingua dalle schede in basso.',
      'ru': 'Быстро переключайтесь к профилю питомца, напоминаниям и языку в нижней панели.',
    },
    'Dostum & Dijital Pasaport Nasıl Kullanılır?': {
      'en': 'How to Use My Pet & Passport?', 'de': 'Mein Haustier & Pass nutzen', 'fr': 'Mon Animal & Passeport', 'es': 'Mi Mascota y Pasaporte', 'it': 'Il Mio Animale & Passaporto', 'ru': 'Питомец и цифровой паспорт',
    },
    'Evcil hayvanınızın kimlik bilgilerini, kilosunu, fotoğrafını ve resmi PDF sağlık pasaportunu buradan yönetirsiniz.': {
      'en': 'Manage your pet\'s ID details, weight, photo, and official PDF health passport here.',
      'de': 'Verwalten Sie hier Ausweisdaten, Gewicht, Foto und den offiziellen PDF-Gesundheitspass.',
      'fr': 'Gérez ici l\'identité, le poids, la photo et le passeport santé PDF officiel.',
      'es': 'Gestiona aquí los datos, peso, foto y el pasaporte de salud oficial en PDF.',
      'it': 'Gestisci qui i dati, il peso, la foto e il passaporto sanitario PDF ufficiale.',
      'ru': 'Управляйте данными, весом, фото и официальным PDF-паспортом здоровья питомца.',
    },
    'Hatırlatıcılar Nasıl Kullanılır?': {
      'en': 'How to Use Reminders?', 'de': 'Erinnerungen nutzen', 'fr': 'Utiliser les Rappels', 'es': 'Cómo usar Recordatorios', 'it': 'Come usare i Promemoria', 'ru': 'Как использовать напоминания',
    },
    'Aşı, ilaç, mama ve veteriner randevularını unutmamak için sesli/bildirimli alarmlar kurabilirsiniz.': {
      'en': 'Set notification alarms so you never miss vaccines, medicines, meals, or vet visits.',
      'de': 'Richten Sie Alarme ein, um keine Impfungen, Medikamente oder Tierarzttermine zu verpassen.',
      'fr': 'Programmez des alertes pour ne manquer aucun vaccin, médicament ou rendez-vous.',
      'es': 'Configura alarmas para no olvidar vacunas, medicinas, comidas o citas veterinarias.',
      'it': 'Imposta avvisi per non dimenticare vaccini, farmaci, pasti o visite veterinarie.',
      'ru': 'Настройте уведомления, чтобы не пропустить прививки, лекарства и визиты к врачу.',
    },
    'Profil & Ayarlar Nasıl Kullanılır?': {
      'en': 'How to Use Profile & Settings?', 'de': 'Profil & Einstellungen', 'fr': 'Profil & Paramètres', 'es': 'Perfil y Ajustes', 'it': 'Profilo e Impostazioni', 'ru': 'Профиль и настройки',
    },
    'Uygulama dilini değiştirebilir, hesap bilgilerinizi ve PatiPlus PRO üyeliğinizi yönetebilirsiniz.': {
      'en': 'Change app language, update account info, and manage your PatiPlus PRO membership.',
      'de': 'Ändern Sie die App-Sprache, Kontodaten und verwalten Sie PatiPlus PRO.',
      'fr': 'Changez la langue, gérez votre compte et votre abonnement PatiPlus PRO.',
      'es': 'Cambia el idioma de la app, datos de cuenta y tu membresía PatiPlus PRO.',
      'it': 'Cambia la lingua dell\'app, i dati dell\'account e gestisci PatiPlus PRO.',
      'ru': 'Меняйте язык приложения, данные аккаунта и статус PatiPlus PRO.',
    },
    'Sağlık Merkezi Nasıl Kullanılır?': {
      'en': 'How to Use Health Center?', 'de': 'Gesundheitszentrum nutzen', 'fr': 'Utiliser le Centre Santé', 'es': 'Centro de Salud', 'it': 'Centro Salute', 'ru': 'Центр здоровья',
    },
    'Aşı takvimi, veteriner randevuları, hastalık belirtileri, ilaçlar ve acil durum müdahalelerini buradan yönetin.': {
      'en': 'Manage vaccine schedules, vet visits, symptom analysis, medications, and emergencies here.',
      'de': 'Verwalten Sie Impfplan, Tierarzttermine, Symptomanalyse, Medikamente und Notfälle.',
      'fr': 'Gérez vaccins, visites véto, analyse des symptômes, médicaments et urgences.',
      'es': 'Gestiona vacunas, citas, análisis de síntomas, medicinas y emergencias.',
      'it': 'Gestisci vaccini, visite, analisi sintomi, farmaci ed emergenze.',
      'ru': 'Управляйте прививками, визитами, анализом симптомов, лекарствами и экстренной помощью.',
    },
    'Hastalık Analizi Nasıl Kullanılır?': {
      'en': 'How to Use Symptom Analysis?', 'de': 'Symptomanalyse nutzen', 'fr': 'Analyse des symptômes', 'es': 'Análisis de Síntomas', 'it': 'Analisi dei Sintomi', 'ru': 'Анализ симптомов',
    },
    'Dostunuzda gördüğünüz reaksiyonları seçerek olası hastalıkları ve aciliyet derecesini anında öğrenebilirsiniz.': {
      'en': 'Select the reactions you notice in your pet to instantly see possible conditions and urgency.',
      'de': 'Wählen Sie beobachtete Symptome aus, um mögliche Erkrankungen und Dringlichkeit zu sehen.',
      'fr': 'Sélectionnez les symptômes observés pour voir les maladies possibles et l\'urgence.',
      'es': 'Selecciona los síntomas observados para ver posibles afecciones y su urgencia.',
      'it': 'Seleziona i sintomi osservati per vedere le possibili cause e l\'urgenza.',
      'ru': 'Выберите наблюдаемые реакции, чтобы сразу увидеть возможные болезни и срочность.',
    },
    'Aşı Takvimi Nasıl Kullanılır?': {
      'en': 'How to Use Vaccine Schedule?', 'de': 'Impfkalender nutzen', 'fr': 'Calendrier vaccinal', 'es': 'Calendario de Vacunas', 'it': 'Calendario Vaccini', 'ru': 'Календарь прививок',
    },
    'Dostunuzun geçmiş ve gelecek aşılarını takip edin, alttaki rehberden hangi aşının ne zaman gerektiğini öğrenin.': {
      'en': 'Track past and upcoming vaccines, and learn when each vaccine is needed from the guide below.',
      'de': 'Verfolgen Sie Impfungen und erfahren Sie unten, wann welche Impfung nötig ist.',
      'fr': 'Suivez vos vaccins et découvrez quand chaque vaccin est nécessaire ci-dessous.',
      'es': 'Controla tus vacunas y descubre abajo cuándo corresponde cada una.',
      'it': 'Monitora i vaccini e scopri nella guida qui sotto quando sono necessari.',
      'ru': 'Отслеживайте прививки и изучайте сроки вакцинации в справочнике ниже.',
    },
    'Beslenme Rehberi Nasıl Kullanılır?': {
      'en': 'How to Use Nutrition Guide?', 'de': 'Ernährungsratgeber nutzen', 'fr': 'Guide Nutrition', 'es': 'Guía de Nutrición', 'it': 'Guida Nutrizione', 'ru': 'Гид по питанию',
    },
    'Günlük kalori/su takibinin yanında dostunuza ne yedireceğinizi, miktarları ve yasaklı gıdaları öğrenin.': {
      'en': 'Track daily calories/water and learn what to feed, exact portions, and toxic foods.',
      'de': 'Verfolgen Sie Kalorien/Wasser und lernen Sie geeignete Lebensmittel, Mengen und Verbote.',
      'fr': 'Suivez calories/eau et découvrez quoi donner, les portions et les aliments toxiques.',
      'es': 'Controla calorías/agua y aprende qué dar de comer, raciones y alimentos tóxicos.',
      'it': 'Monitora calorie/acqua e scopri cosa dare, le porzioni e i cibi tossici.',
      'ru': 'Контролируйте калории и воду, изучайте рецепты, порции и запрещённые продукты.',
    },
    'Bakım Rehberi Nasıl Kullanılır?': {
      'en': 'How to Use Care Guide?', 'de': 'Pflegeratgeber nutzen', 'fr': 'Guide de Soin', 'es': 'Guía de Cuidado', 'it': 'Guida alla Cura', 'ru': 'Гид по уходу',
    },
    'Tüy tarama, banyo, tırnak, kulak ve diş bakımını adım adım öğrenip haftalık bakım listesini takip edin.': {
      'en': 'Learn brushing, bathing, nails, ears, and dental care step by step with the weekly checklist.',
      'de': 'Lernen Sie Bürsten, Baden, Krallen-, Ohren- und Zahnpflege Schritt für Schritt.',
      'fr': 'Apprenez brossage, bain, griffes, oreilles et dents étape par étape.',
      'es': 'Aprende cepillado, baño, uñas, oídos y dientes paso a paso.',
      'it': 'Impara spazzolatura, bagno, unghie, orecchie e denti passo dopo passo.',
      'ru': 'Изучайте уход за шерстью, когтями, ушами и зубами по шагам.',
    },
    'Eğitim Rehberi Nasıl Kullanılır?': {
      'en': 'How to Use Training Guide?', 'de': 'Trainingsratgeber nutzen', 'fr': 'Guide d\'Éducation', 'es': 'Guía de Educación', 'it': 'Guida Educazione', 'ru': 'Гид по обучению',
    },
    'Temel itaat, tuvalet ve sosyalleşme eğitimlerini pozitif yöntemlerle adım adım öğretir.': {
      'en': 'Teaches basic obedience, potty training, and socialization step by step with positive methods.',
      'de': 'Vermittelt Grundgehorsam, Stubenreinheit und Sozialisierung positiv Schritt für Schritt.',
      'fr': 'Enseigne l\'obéissance, la propreté et la socialisation avec des méthodes positives.',
      'es': 'Enseña obediencia básica, higiene y socialización paso a paso de forma positiva.',
      'it': 'Insegna obbedienza, igiene e socializzazione passo dopo passo con metodi positivi.',
      'ru': 'Обучает базовым командам, туалету и социализации мягкими позитивными методами.',
    },
    'Davranış Rehberi Nasıl Kullanılır?': {
      'en': 'How to Use Behavior Guide?', 'de': 'Verhaltensratgeber nutzen', 'fr': 'Guide Comportement', 'es': 'Guía de Comportamiento', 'it': 'Guida Comportamento', 'ru': 'Гид по поведению',
    },
    'Havlama, tırmalama, ısırma veya korku gibi davranışların nedenlerini ve kesin çözüm adımlarını gösterir.': {
      'en': 'Shows why barking, scratching, biting, or fear happens and exact steps to solve it.',
      'de': 'Zeigt Ursachen von Bellen, Kratzen, Beißen oder Angst und konkrete Lösungsschritte.',
      'fr': 'Explique les causes des aboiements, griffures, morsures ou peurs et comment agir.',
      'es': 'Muestra por qué ocurren ladridos, arañazos, mordidas o miedos y cómo solucionarlos.',
      'it': 'Spiega le cause di abbaio, graffi, morsi o paura e i passi per risolverli.',
      'ru': 'Показывает причины лая, царапанья, укусов или страха и шаги к решению.',
    },

    // --- PageGuideButton Adımlar & İpuçları (Tüm Sayfalar) ---
    'Üstteki yeşil pasaport kartından "Düzenle" ile yaş, kilo, cins ve mikroçip bilgilerini güncelleyin.': {
      'en': 'Tap "Edit" on the green passport card above to update age, weight, breed, and microchip info.',
      'de': 'Tippen Sie oben auf "Bearbeiten", um Alter, Gewicht, Rasse und Mikrochip zu aktualisieren.',
      'fr': 'Appuyez sur "Modifier" sur la carte passeport pour mettre à jour âge, poids, race et puce.',
      'es': 'Toca "Editar" en la tarjeta del pasaporte para actualizar edad, peso, raza y microchip.',
      'it': 'Tocca "Modifica" sulla scheda passaporto per aggiornare età, peso, razza e microchip.',
      'ru': 'Нажмите «Изменить» на карте паспорта, чтобы обновить возраст, вес, породу и чип.',
    },
    '"PDF Pasaport" butonuna basarak veteriner veya seyahatler için resmi sağlık çıktısı alın.': {
      'en': 'Tap "PDF Passport" to generate an official health document for vets or travel.',
      'de': 'Tippen Sie auf "PDF-Pass", um ein offizielles Gesundheitsdokument für Tierarzt oder Reisen zu erstellen.',
      'fr': 'Appuyez sur "Passeport PDF" pour obtenir un document officiel pour le vétérinaire ou les voyages.',
      'es': 'Toca "Pasaporte PDF" para obtener un documento oficial para el veterinario o viajes.',
      'it': 'Tocca "Passaporto PDF" per generare un documento ufficiale per veterinario o viaggi.',
      'ru': 'Нажмите «PDF-паспорт», чтобы получить документ для ветеринара или поездок.',
    },
    'Birden fazla evcil dostunuz varsa üstteki seçiciden "+" ile yeni dost ekleyebilirsiniz.': {
      'en': 'If you have multiple pets, tap "+" in the top selector to add another pet.',
      'de': 'Wenn Sie mehrere Haustiere haben, tippen Sie oben auf "+", um weitere hinzuzufügen.',
      'fr': 'Si vous avez plusieurs animaux, appuyez sur "+" en haut pour en ajouter un.',
      'es': 'Si tienes varias mascotas, toca "+" arriba para añadir otra.',
      'it': 'Se hai più animali, tocca "+" in alto per aggiungerne un altro.',
      'ru': 'Если у вас несколько питомцев, нажмите «+» наверху, чтобы добавить нового.',
    },
    'Düzenli kilo takibi, hastalıkların erken fark edilmesinde en önemli göstergedir.': {
      'en': 'Regular weight tracking is one of the best ways to detect illnesses early.',
      'de': 'Regelmäßige Gewichtskontrolle hilft, Krankheiten frühzeitig zu erkennen.',
      'fr': 'Le suivi régulier du poids aide à détecter les maladies précocement.',
      'es': 'El control regular del peso ayuda a detectar enfermedades a tiempo.',
      'it': 'Il controllo regolare del peso aiuta a rilevare presto eventuali malattie.',
      'ru': 'Регулярный контроль веса помогает вовремя заметить болезни.',
    },
    '"Yeni Hatırlatıcı" butonuna basıp başlık, tarih ve saat seçin.': {
      'en': 'Tap "New Reminder" and choose a title, date, and time.',
      'de': 'Tippen Sie auf "Neue Erinnerung" und wählen Sie Titel, Datum und Uhrzeit.',
      'fr': 'Appuyez sur "Nouveau rappel" et choisissez titre, date et heure.',
      'es': 'Toca "Nuevo recordatorio" y elige título, fecha y hora.',
      'it': 'Tocca "Nuovo promemoria" e scegli titolo, data e ora.',
      'ru': 'Нажмите «Новое напоминание» и выберите название, дату и время.',
    },
    'Tek seferlik veya günlük/haftalık tekrarlayan hatırlatma belirleyin.': {
      'en': 'Set a one-time alert or a daily/weekly recurring reminder.',
      'de': 'Legen Sie eine einmalige oder täglich/wöchentlich wiederkehrende Erinnerung fest.',
      'fr': 'Définissez une alerte unique ou récurrente (quotidienne/hebdomadaire).',
      'es': 'Configura una alerta única o recurrente (diaria o semanal).',
      'it': 'Imposta un avviso singolo o ricorrente (giornaliero/settimanale).',
      'ru': 'Настройте разовое или повторяющееся (ежедневно/еженедельно) уведомление.',
    },
    'Tamamladığınız görevleri yanındaki kutucuğa basarak işaretleyin.': {
      'en': 'Check off completed tasks by tapping the box next to them.',
      'de': 'Haken Sie erledigte Aufgaben im Kästchen daneben ab.',
      'fr': 'Cochez la case à côté des tâches terminées.',
      'es': 'Marca las tareas completadas tocando la casilla junto a ellas.',
      'it': 'Spunta le attività completate toccando la casella accanto.',
      'ru': 'Отмечайте выполненные задачи флажком рядом с ними.',
    },
    'İlaç saatlerini ve aylık parazit damlalarını kurarak hiçbir dozu atlamayın.': {
      'en': 'Set reminders for medication times and monthly parasite drops so you never miss a dose.',
      'de': 'Richten Sie Alarme für Medikamente und monatliche Parasitentropfen ein.',
      'fr': 'Programmez les heures de médicaments et traitements antiparasitaires mensuels.',
      'es': 'Programa horas de medicación y pipetas mensuales para no olvidar ninguna dosis.',
      'it': 'Imposta orari di farmaci e antiparassitari mensili per non saltare dosi.',
      'ru': 'Настройте время приёма лекарств и ежемесячных обработок от паразитов.',
    },
    'Dil seçeneklerinden Türkçe, İngilizce, Almanca, Fransızca, İspanyolca, İtalyanca veya Rusça seçin.': {
      'en': 'Choose Turkish, English, German, French, Spanish, Italian, or Russian from language options.',
      'de': 'Wählen Sie Türkisch, Englisch, Deutsch, Französisch, Spanisch, Italienisch oder Russisch.',
      'fr': 'Choisissez turc, anglais, allemand, français, espagnol, italien ou russe.',
      'es': 'Elige turco, inglés, alemán, francés, español, italiano o ruso.',
      'it': 'Scegli turco, inglese, tedesco, francese, spagnolo, italiano o russo.',
      'ru': 'Выберите турецкий, английский, немецкий, французский, испанский, итальянский или русский.',
    },
    'PatiPlus PRO kartına basarak ömür boyu reklamsız deneyim ve beklemesiz PDF pasaport açabilirsiniz.': {
      'en': 'Tap the PatiPlus PRO card to unlock lifetime ad-free access and instant PDF passports.',
      'de': 'Tippen Sie auf PatiPlus PRO für lebenslange Werbefreiheit und sofortige PDF-Pässe.',
      'fr': 'Appuyez sur PatiPlus PRO pour supprimer les pubs à vie et débloquer les PDF instantanés.',
      'es': 'Toca PatiPlus PRO para eliminar anuncios de por vida y abrir PDF al instante.',
      'it': 'Tocca PatiPlus PRO per avere l\'app senza pubblicità a vita e PDF istantanei.',
      'ru': 'Нажмите на карту PatiPlus PRO для отключения рекламы навсегда и мгновенных PDF.',
    },
    'Yedekleme ve gizlilik ayarlarınızı bu ekrandan kontrol edin.': {
      'en': 'Check your backup and privacy settings from this screen.',
      'de': 'Überprüfen Sie hier Ihre Backup- und Datenschutzeinstellungen.',
      'fr': 'Vérifiez vos paramètres de sauvegarde et de confidentialité ici.',
      'es': 'Revisa tus ajustes de copia de seguridad y privacidad aquí.',
      'it': 'Controlla le impostazioni di backup e privacy da questa schermata.',
      'ru': 'Управляйте настройками резервного копирования и приватности на этом экране.',
    },
    'Dil değiştirdiğinizde tüm rehberler ve butonlar anında seçtiğiniz dile çevrilir.': {
      'en': 'When you change the language, guides and buttons update immediately.',
      'de': 'Beim Sprachwechsel werden Ratgeber und Schaltflächen sofort übersetzt.',
      'fr': 'Lorsque vous changez la langue, les guides et boutons se mettent à jour aussitôt.',
      'es': 'Al cambiar el idioma, las guías y botones se actualizan al instante.',
      'it': 'Cambiando lingua, guide e pulsanti si aggiornano immediatamente.',
      'ru': 'При смене языка руководства и кнопки переводятся мгновенно.',
    },
    'Öncelikle üstten işlem yapmak istediğiniz evcil dostunuzu seçin.': {
      'en': 'First, select the pet you want to manage from the top selector.',
      'de': 'Wählen Sie zuerst oben das gewünschte Haustier aus.',
      'fr': 'Sélectionnez d\'abord votre animal en haut de l\'écran.',
      'es': 'Primero, selecciona tu mascota en la parte superior.',
      'it': 'Prima seleziona il tuo animale dal selettore in alto.',
      'ru': 'Сначала выберите нужного питомца в верхней панели.',
    },
    'Belirti gördüğünüzde "Hastalık Belirtileri" kartına girip seçenekli analiz yapın.': {
      'en': 'When you notice symptoms, open "Disease Symptoms" for interactive analysis.',
      'de': 'Bei Symptomen öffnen Sie "Krankheitssymptome" für die interaktive Analyse.',
      'fr': 'En cas de symptômes, ouvrez "Symptômes" pour une analyse interactive.',
      'es': 'Si notas síntomas, abre "Síntomas" para un análisis interactivo.',
      'it': 'Se noti sintomi, apri "Sintomi" per un\'analisi interattiva.',
      'ru': 'При появлении симптомов откройте раздел «Симптомы болезней» для анализа.',
    },
    'Aşı ve ilaçları düzenli kaydederek dostunuzun dijital sağlık geçmişini oluşturun.': {
      'en': 'Log vaccines and medications regularly to build a digital health history.',
      'de': 'Tragen Sie Impfungen und Medikamente regelmäßig in die digitale Akte ein.',
      'fr': 'Enregistrez vaccins et médicaments pour créer un dossier médical numérique.',
      'es': 'Registra vacunas y medicinas para crear su historial médico digital.',
      'it': 'Registra vaccini e farmaci per creare la cartella clinica digitale.',
      'ru': 'Регулярно записывайте прививки и лекарства в цифровую медкарту.',
    },
    'Acil bir durumda "Acil Durumlar" kutusuna basarak ilk yardım adımlarını hemen okuyabilirsiniz.': {
      'en': 'In an emergency, tap "Emergency" to read first-aid steps immediately.',
      'de': 'Im Notfall tippen Sie auf "Notfälle" für sofortige Erste-Hilfe-Schritte.',
      'fr': 'En cas d\'urgence, touchez "Urgences" pour lire les gestes de premiers secours.',
      'es': 'En una emergencia, toca "Emergencias" para ver los primeros auxilios.',
      'it': 'In caso di emergenza, tocca "Emergenze" per leggere subito il primo soccorso.',
      'ru': 'В экстренном случае нажмите «Экстренные ситуации» для первой помощи.',
    },
    'Sorun gördüğünüz vücut bölgesinin penceresine (Sindirim, Solunum, Göz/Kulak vb.) dokunup açın.': {
      'en': 'Tap to open the body area where you notice an issue (Digestion, Breathing, Eyes/Ears, etc.).',
      'de': 'Öffnen Sie den betroffenen Körperbereich (Verdauung, Atmung, Augen/Ohren usw.).',
      'fr': 'Ouvrez la zone concernée (Digestion, Respiration, Yeux/Oreilles, etc.).',
      'es': 'Abre la zona afectada (Digestión, Respiración, Ojos/Oídos, etc.).',
      'it': 'Apri l\'area interessata (Digestione, Respirazione, Occhi/Orecchie, ecc.).',
      'ru': 'Откройте нужный раздел (Пищеварение, Дыхание, Глаза/Уши и т.д.).',
    },
    'Gördüğünüz tüm belirtileri işaretleyin; aşağıda olası hastalıklar ve aciliyet durumu otomatik çıkar.': {
      'en': 'Select all symptoms you observe; possible conditions and urgency appear automatically below.',
      'de': 'Wählen Sie alle Symptome; mögliche Erkrankungen und Dringlichkeit erscheinen unten.',
      'fr': 'Sélectionnez les symptômes ; les causes possibles et l\'urgence s\'affichent ci-dessous.',
      'es': 'Marca los síntomas; abajo aparecerán posibles afecciones y su urgencia.',
      'it': 'Seleziona i sintomi; sotto appariranno le possibili cause e l\'urgenza.',
      'ru': 'Отметьте все симптомы; возможные болезни и срочность появятся ниже.',
    },
    'Sonucu "Belirtilerime Kaydet" ile kaydedip veterinerinize gösterebilirsiniz.': {
      'en': 'Save the result with "Save to My Symptoms" to share with your vet.',
      'de': 'Speichern Sie das Ergebnis für Ihren Tierarztbesuch.',
      'fr': 'Enregistrez le résultat pour le montrer à votre vétérinaire.',
      'es': 'Guarda el resultado para mostrarlo a tu veterinario.',
      'it': 'Salva il risultato per mostrarlo al veterinario.',
      'ru': 'Сохраните результат, чтобы показать его ветеринару.',
    },
    'Kırmızı "ACİL" uyarısı gördüğünüz durumlarda vakit kaybetmeden veteriner hekime başvurun.': {
      'en': 'Whenever you see a red "URGENT" warning, contact a veterinarian immediately.',
      'de': 'Bei einer roten "NOTFALL"-Warnung suchen Sie sofort einen Tierarzt auf.',
      'fr': 'En cas d\'alerte rouge "URGENT", consultez un vétérinaire sans attendre.',
      'es': 'Si ves una alerta roja "URGENTE", acude al veterinario de inmediato.',
      'it': 'Se vedi un avviso rosso "URGENTE", contatta subito un veterinario.',
      'ru': 'При красном предупреждении «СРОЧНО» немедленно обратитесь к ветеринару.',
    },
    'Üstteki "Aşı Ekle" butonuyla yaptırdığınız veya planladığınız aşıları tarihle kaydedin.': {
      'en': 'Use "Add Vaccine" above to record completed or planned vaccines with dates.',
      'de': 'Nutzen Sie "Impfung hinzufügen" oben, um Impfungen mit Datum zu speichern.',
      'fr': 'Utilisez "Ajouter un vaccin" en haut pour enregistrer vos vaccins avec leur date.',
      'es': 'Usa "Añadir vacuna" arriba para registrar vacunas realizadas o futuras.',
      'it': 'Usa "Aggiungi vaccino" sopra per registrare vaccini fatti o futuri.',
      'ru': 'Нажмите «Добавить прививку» наверху, чтобы записать вакцинацию с датой.',
    },
    'Alttaki "Aşı & Parazit Öğretici Rehberi"nden türünüze göre eksik temel aşılarınızı kontrol edin.': {
      'en': 'Check missing core vaccines for your pet species in the guide below.',
      'de': 'Prüfen Sie fehlende Grundimpfungen im Ratgeber weiter unten.',
      'fr': 'Vérifiez les vaccins manquants pour votre espèce dans le guide ci-dessous.',
      'es': 'Comprueba las vacunas faltantes para tu especie en la guía de abajo.',
      'it': 'Controlla i vaccini mancanti per la tua specie nella guida qui sotto.',
      'ru': 'Проверьте недостающие прививки для вашего вида в справочнике ниже.',
    },
    'Eksik gördüğünüz aşının altındaki "Takvimime Ekle" butonuna basıp tek dokunuşla ekleyin.': {
      'en': 'Tap "Add to Schedule" under any missing vaccine to add it in one tap.',
      'de': 'Tippen Sie unter einer fehlenden Impfung auf "Zum Kalender hinzufügen".',
      'fr': 'Touchez "Ajouter au calendrier" sous un vaccin manquant.',
      'es': 'Toca "Añadir al calendario" bajo cualquier vacuna faltante.',
      'it': 'Tocca "Aggiungi al calendario" sotto un vaccino mancante.',
      'ru': 'Нажмите «Добавить в календарь» под нужной прививкой.',
    },
    'Aşıdan 3-5 gün önce iç parazit uygulamasının yapılmış olması aşının tutması için önemlidir.': {
      'en': 'Deworming 3–5 days before vaccination helps ensure proper immunity.',
      'de': 'Eine Entwurmung 3–5 Tage vor der Impfung unterstützt die Impfwirkung.',
      'fr': 'Vermifuger 3 à 5 jours avant le vaccin aide à une bonne immunité.',
      'es': 'Desparasitar 3–5 días antes de vacunar ayuda a una mejor inmunidad.',
      'it': 'Sverminare 3–5 giorni prima del vaccino aiuta la risposta immunitaria.',
      'ru': 'Дегельминтизация за 3–5 дней до прививки важна для выработки иммунитета.',
    },
    '"Ne Yedirelim?" bölümünde tür ve kategori seçerek pratik tarifleri ve porsiyonları okuyun.': {
      'en': 'Choose species and category in "What to Feed?" to read recipes and portions.',
      'de': 'Wählen Sie Tierart und Kategorie unter "Was füttern?" für Rezepte und Portionen.',
      'fr': 'Choisissez espèce et catégorie dans "Que donner ?" pour voir recettes et portions.',
      'es': 'Elige especie y categoría en "¿Qué dar de comer?" para ver recetas y raciones.',
      'it': 'Scegli specie e categoria in "Cosa dare?" per ricette e porzioni.',
      'ru': 'Выберите вид и категорию в разделе «Чем кормить?» для рецептов и порций.',
    },
    'Günlük su ve öğün halkalarından dostunuzun gün içinde ne kadar yediğini işaretleyin.': {
      'en': 'Track daily meals and water intake using the interactive rings.',
      'de': 'Verfolgen Sie tägliche Mahlzeiten und Wasseraufnahme über die Ringe.',
      'fr': 'Suivez les repas et l\'eau consommée grâce aux anneaux quotidiens.',
      'es': 'Controla las comidas y el agua diaria con los anillos interactivos.',
      'it': 'Monitora pasti e acqua giornaliera tramite gli anelli interattivi.',
      'ru': 'Отмечайте приёмы пищи и воду за день с помощью трекеров.',
    },
    'Alttaki "Güvenli & Zehirli Gıdalar" listesinden zararlı yiyecekleri mutlaka kontrol edin.': {
      'en': 'Always check the "Safe & Toxic Foods" list below to avoid harmful items.',
      'de': 'Prüfen Sie unten die Liste "Sichere & giftige Lebensmittel".',
      'fr': 'Vérifiez la liste "Aliments sûrs et toxiques" ci-dessous.',
      'es': 'Revisa la lista de "Alimentos seguros y tóxicos" abajo.',
      'it': 'Controlla la lista "Cibi sicuri e tossici" qui sotto.',
      'ru': 'Обязательно проверяйте список «Безопасные и токсичные продукты» ниже.',
    },
    'Ev yapımı öğünlerde asla tuz, soğan, sarımsak ve baharat kullanmayın.': {
      'en': 'Never use salt, onion, garlic, or spices in homemade pet meals.',
      'de': 'Verwenden Sie niemals Salz, Zwiebeln, Knoblauch oder Gewürze.',
      'fr': 'N\'utilisez jamais de sel, oignon, ail ou épices dans les repas maison.',
      'es': 'Nunca uses sal, cebolla, ajo ni especias en comidas caseras.',
      'it': 'Non usare mai sale, cipolla, aglio o spezie nei pasti casalinghi.',
      'ru': 'Никогда не добавляйте соль, лук, чеснок и специи в домашнюю еду.',
    },
    'Dostunuzun türüne göre açılan bakım kartlarına dokunarak adım adım uygulama rehberini okuyun.': {
      'en': 'Tap the care cards for your pet type to read step-by-step instructions.',
      'de': 'Tippen Sie auf die Pflegekarten für Schritt-für-Schritt-Anleitungen.',
      'fr': 'Touchez les fiches de soin pour lire les instructions étape par étape.',
      'es': 'Toca las tarjetas de cuidado para leer las instrucciones paso a paso.',
      'it': 'Tocca le schede di cura per leggere le istruzioni passo dopo passo.',
      'ru': 'Нажмите на карточки ухода для пошаговой инструкции.',
    },
    'Haftalık bakım kontrol listesinden yaptığınız temizlik ve bakımları işaretleyin.': {
      'en': 'Check off completed grooming and cleaning tasks on the weekly checklist.',
      'de': 'Haken Sie erledigte Pflegeaufgaben in der Wochenliste ab.',
      'fr': 'Cochez les soins effectués dans la liste hebdomadaire.',
      'es': 'Marca los cuidados realizados en la lista semanal.',
      'it': 'Spunta le cure completate nella lista settimanale.',
      'ru': 'Отмечайте выполненный уход в еженедельном чек-листе.',
    },
    'En alttaki "Doğru Bilinen Yanlışlar" kısmından yaygın hataları öğrenin.': {
      'en': 'Learn common misconceptions in the "Myths vs Facts" section below.',
      'de': 'Erfahren Sie häufige Irrtümer im Abschnitt "Mythen & Fakten".',
      'fr': 'Découvrez les idées reçues dans "Mythes et réalités" ci-dessous.',
      'es': 'Aprende errores comunes en "Mitos y realidades" abajo.',
      'it': 'Scopri i falsi miti nella sezione "Miti e realtà" qui sotto.',
      'ru': 'Изучите частые ошибки в разделе «Мифы и факты» ниже.',
    },
    'Bakım işlemlerini kısa tutup ardından ödül vererek dostunuzun sevmesini sağlayın.': {
      'en': 'Keep grooming sessions short and reward afterwards so your pet enjoys them.',
      'de': 'Halten Sie die Pflege kurz und belohnen Sie Ihr Tier danach.',
      'fr': 'Gardez les séances courtes et récompensez votre animal ensuite.',
      'es': 'Haz sesiones cortas y premia después para que tu mascota las disfrute.',
      'it': 'Mantieni brevi le sessioni e premia dopo per renderle piacevoli.',
      'ru': 'Делайте уход коротким и хвалите питомца после процедуры.',
    },
    'Alttaki rehberler bölümünden hayvan türünüzü ve öğrenmek istediğiniz konuyu filtreleyin.': {
      'en': 'Filter by pet species and topic in the training guides section below.',
      'de': 'Filtern Sie unten im Trainingsbereich nach Tierart und Thema.',
      'fr': 'Filtrez par espèce et sujet dans les guides d\'éducation ci-dessous.',
      'es': 'Filtra por especie y tema en las guías de entrenamiento abajo.',
      'it': 'Filtra per specie e argomento nelle guide qui sotto.',
      'ru': 'Фильтруйте по виду питомца и теме в руководствах ниже.',
    },
    'Bir eğitim kartına dokunarak adım adım nasıl öğreteceğinizi okuyun.': {
      'en': 'Tap any training card to read how to teach it step by step.',
      'de': 'Tippen Sie auf eine Trainingskarte für die Schritt-für-Schritt-Anleitung.',
      'fr': 'Touchez une fiche pour lire comment l\'enseigner étape par étape.',
      'es': 'Toca una tarjeta para leer cómo enseñarlo paso a paso.',
      'it': 'Tocca una scheda per leggere come insegnarlo passo dopo passo.',
      'ru': 'Нажмите на карточку, чтобы увидеть пошаговое обучение.',
    },
    '"Hedef Ekle" butonuyla çalıştığınız komutların ilerlemesini kaydedin.': {
      'en': 'Use "Add Goal" to track progress on the commands you are practicing.',
      'de': 'Nutzen Sie "Ziel hinzufügen", um Ihren Trainingsfortschritt festzuhalten.',
      'fr': 'Utilisez "Ajouter un objectif" pour suivre vos progrès.',
      'es': 'Usa "Añadir objetivo" para registrar el progreso de los comandos.',
      'it': 'Usa "Aggiungi obiettivo" per tracciare i progressi.',
      'ru': 'Нажмите «Добавить цель», чтобы отслеживать прогресс команд.',
    },
    'Kısa (5-10 dakikalık) ve ödül odaklı çalışmalar ceza yönteminden kat kat etkilidir.': {
      'en': 'Short (5–10 min) reward-based sessions are far more effective than punishment.',
      'de': 'Kurze (5–10 Min.) Trainingseinheiten mit Belohnung wirken viel besser als Strafen.',
      'fr': 'Des séances courtes (5–10 min) avec récompense sont bien plus efficaces.',
      'es': 'Sesiones cortas (5–10 min) con premios son mucho más efectivas que el castigo.',
      'it': 'Sessioni brevi (5–10 min) con premi sono molto più efficaci delle punizioni.',
      'ru': 'Короткие (5–10 мин) занятия с поощрением гораздо эффективнее наказаний.',
    },
    'Üstten yaşadığınız davranış sorununu kayıt altına alıp gelişimini takip edebilirsiniz.': {
      'en': 'Record behavioral issues above and track improvement over time.',
      'de': 'Erfassen Sie Verhaltensprobleme oben und verfolgen Sie die Besserung.',
      'fr': 'Enregistrez les problèmes ci-dessus et suivez l\'évolution.',
      'es': 'Registra problemas de conducta arriba y sigue su evolución.',
      'it': 'Registra i problemi sopra e monitora i miglioramenti.',
      'ru': 'Записывайте проблемы поведения наверху и отслеживайте прогресс.',
    },
    'Alttaki tür ve konu filtrelerinden (İletişim, Alışkanlık, Stres vb.) ilgili rehberi seçin.': {
      'en': 'Select the relevant guide using species and topic filters below.',
      'de': 'Wählen Sie unten über Tierart- und Themenfilter den passenden Ratgeber.',
      'fr': 'Sélectionnez le guide adapté via les filtres d\'espèce et de sujet.',
      'es': 'Elige la guía usando los filtros de especie y tema abajo.',
      'it': 'Scegli la guida tramite i filtri per specie e argomento.',
      'ru': 'Выберите нужное руководство с помощью фильтров вида и темы ниже.',
    },
    'Kartı açarak "Adım Adım Ne Yapmalısınız?" ve "Asla Yapmayın" kurallarını uygulayın.': {
      'en': 'Open the card to follow "What to Do Step by Step" and "Never Do" rules.',
      'de': 'Öffnen Sie die Karte für konkrete Lösungsschritte und Verbote.',
      'fr': 'Ouvrez la fiche pour voir les étapes et les erreurs à éviter.',
      'es': 'Abre la tarjeta para ver los pasos y lo que nunca debes hacer.',
      'it': 'Apri la scheda per vedere i passi da seguire e cosa non fare.',
      'ru': 'Откройте карточку, чтобы увидеть пошаговый план и запреты.',
    },
    'İstenmeyen davranışa bağırmak yerine doğru davranışı yaptığı saniye ödüllendirin.': {
      'en': 'Instead of shouting at unwanted behavior, reward the exact second your pet behaves calmly.',
      'de': 'Statt zu schimpfen, belohnen Sie Ihr Tier genau in der Sekunde ruhigen Verhaltens.',
      'fr': 'Au lieu de crier, récompensez à la seconde même où l\'animal adopte le bon comportement.',
      'es': 'En lugar de gritar, premia en el instante exacto en que se porte bien.',
      'it': 'Invece di sgridare, premia nell\'istante esatto in cui si comporta bene.',
      'ru': 'Вместо крика поощряйте питомца в ту же секунду, когда он ведёт себя правильно.',
    },
  };
}
