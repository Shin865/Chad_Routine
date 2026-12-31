/// Katalog ringkas panduan alat latihan rumah & gym (14 alat umum).
/// Teks ditulis mandiri, <= 3 langkah setel, 1 peringatan keselamatan.
class GymEquipmentGuideItem {
  final String id;
  final String name;
  final String category; // 'rumah' | 'gym' | 'keduanya'
  final List<String> muscles;
  final List<String> setupSteps;
  final String warning;

  const GymEquipmentGuideItem({
    required this.id,
    required this.name,
    required this.category,
    required this.muscles,
    required this.setupSteps,
    required this.warning,
  });
}

class GymEquipmentGuide {
  GymEquipmentGuide._();

  static const List<GymEquipmentGuideItem> items = [
    GymEquipmentGuideItem(
      id: 'matras',
      name: 'Matras latihan',
      category: 'rumah',
      muscles: ['core', 'glute'],
      setupSteps: [
        'Gelar di lantai rata dan tidak licin.',
        'Sisakan ruang 1 meter di sekeliling tubuh.',
      ],
      warning: 'Hindari alas terlalu tebal agar pergelangan tetap stabil.',
    ),
    GymEquipmentGuideItem(
      id: 'resistance_band',
      name: 'Resistance band',
      category: 'rumah',
      muscles: ['punggung', 'bahu', 'biseps', 'glute'],
      setupSteps: [
        'Periksa karet tidak retak sebelum ditarik.',
        'Pegang kuat atau kaitkan di titik kokoh setinggi dada.',
      ],
      warning: 'Jangan lepas mendadak agar tidak memantul ke wajah.',
    ),
    GymEquipmentGuideItem(
      id: 'dumbbell',
      name: 'Dumbbell',
      category: 'keduanya',
      muscles: ['dada', 'punggung', 'bahu', 'biseps', 'triseps', 'kuadrisep'],
      setupSteps: [
        'Pilih beban ringan untuk pemanasan (sisakan 2–3 repetisi).',
        'Pastikan kunci pelat rapat bila model bongkar-pasang.',
      ],
      warning: 'Jangan membanting ke lantai atau di dekat kaki.',
    ),
    GymEquipmentGuideItem(
      id: 'bench',
      name: 'Bangku (Bench)',
      category: 'keduanya',
      muscles: ['dada', 'bahu', 'triseps'],
      setupSteps: [
        'Atur sudut sandaran (datar/incline) lalu kunci pin.',
        'Tekan sedikit sandaran untuk memastikan tidak bergeser.',
      ],
      warning: 'Pastikan kaki menapak mantap di lantai saat mendorong.',
    ),
    GymEquipmentGuideItem(
      id: 'barbell',
      name: 'Barbell',
      category: 'gym',
      muscles: ['dada', 'punggung', 'kuadrisep', 'hamstring', 'glute'],
      setupSteps: [
        'Pasang pelat beban seimbang di kiri dan kanan.',
        'Kunci dengan collar/penjepit di kedua ujung.',
      ],
      warning: 'Gunakan pengaman rak (safety bar) untuk angkatan berat.',
    ),
    GymEquipmentGuideItem(
      id: 'squat_rack',
      name: 'Rak squat (Power rack)',
      category: 'gym',
      muscles: ['kuadrisep', 'glute', 'hamstring'],
      setupSteps: [
        'Atur tinggi kait (J-cup) sedikit di bawah bahu.',
        'Pasang safety bar sedikit di bawah posisi squat terbawah.',
      ],
      warning: 'Selalu melangkah mundur pelan dan periksa posisi kaki.',
    ),
    GymEquipmentGuideItem(
      id: 'leg_press',
      name: 'Leg press mesin',
      category: 'gym',
      muscles: ['kuadrisep', 'glute', 'hamstring'],
      setupSteps: [
        'Tempelkan punggung bawah dan pinggul rapat ke sandaran.',
        'Letakkan kaki selebar bahu di tengah pijakan.',
      ],
      warning: 'Jangan mengunci lutut lurus penuh di puncak gerakan.',
    ),
    GymEquipmentGuideItem(
      id: 'lat_pulldown',
      name: 'Lat pulldown',
      category: 'gym',
      muscles: ['punggung', 'biseps'],
      setupSteps: [
        'Atur bantalan paha agar kaki terkunci nyaman.',
        'Pegang palang sedikit lebih lebar dari bahu.',
      ],
      warning: 'Tarik ke dada atas, bukan ke belakang leher.',
    ),
    GymEquipmentGuideItem(
      id: 'chest_press_machine',
      name: 'Chest press mesin',
      category: 'gym',
      muscles: ['dada', 'bahu', 'triseps'],
      setupSteps: [
        'Atur tinggi kursi agar pegangan sejajar tengah dada.',
        'Tempelkan bahu dan punggung pada sandaran.',
      ],
      warning: 'Kendalikan beban saat kembali, jangan dilepas jatuh.',
    ),
    GymEquipmentGuideItem(
      id: 'seated_row',
      name: 'Seated row',
      category: 'gym',
      muscles: ['punggung', 'biseps'],
      setupSteps: [
        'Duduk tegak, lutut sedikit menekuk di pijakan.',
        'Tarik pegangan ke arah perut bawah sambil rapatkan belikat.',
      ],
      warning: 'Hindari membungkuk atau mengayunkan punggung bawah.',
    ),
    GymEquipmentGuideItem(
      id: 'cable',
      name: 'Cable machine',
      category: 'gym',
      muscles: ['dada', 'punggung', 'bahu', 'triseps', 'core'],
      setupSteps: [
        'Geser katrol ke tinggi yang diinginkan lalu pastikan pin masuk.',
        'Pasang pegangan (rope/bar) dan cek karabiner terkunci.',
      ],
      warning: 'Kembalikan beban perlahan agar tumpukan tidak membentur.',
    ),
    GymEquipmentGuideItem(
      id: 'leg_extension',
      name: 'Leg extension',
      category: 'gym',
      muscles: ['kuadrisep'],
      setupSteps: [
        'Sejajarkan lutut dengan poros putar mesin.',
        'Atur bantalan pergelangan di atas punggung kaki.',
      ],
      warning: 'Gunakan beban moderat bila ada riwayat nyeri lutut.',
    ),
    GymEquipmentGuideItem(
      id: 'leg_curl',
      name: 'Leg curl',
      category: 'gym',
      muscles: ['hamstring'],
      setupSteps: [
        'Atur bantalan tepat di atas tumit/betis bawah.',
        'Jaga pinggul tetap menempel pada bangku.',
      ],
      warning: 'Tekuk dengan kontrol penuh tanpa menghentak.',
    ),
    GymEquipmentGuideItem(
      id: 'treadmill',
      name: 'Treadmill',
      category: 'gym',
      muscles: ['kuadrisep', 'betis'],
      setupSteps: [
        'Berdiri di tepi samping sebelum menyalakan sabuk.',
        'Mulai kecepatan rendah lalu naikkan bertahap.',
      ],
      warning: 'Kaitkan klip pengaman di baju saat berlari.',
    ),
    GymEquipmentGuideItem(
      id: 'stationary_bike',
      name: 'Sepeda statis',
      category: 'gym',
      muscles: ['kuadrisep', 'hamstring', 'betis'],
      setupSteps: [
        'Atur tinggi sadel agar lutut sedikit menekuk di posisi bawah.',
        'Atur resistansi ringan di 2 menit pertama.',
      ],
      warning: 'Hentikan bila terasa nyeri tajam pada lutut.',
    ),
  ];
}
