class Category {
  final int code;
  final String name;
  final List<String> words;

  Category(this.code, this.name, this.words);

}

class GameSettings {
  final int wordsTimerInSec;

  GameSettings(this.wordsTimerInSec);
}


List<Category> getDummyCategories(){
  return [
    Category(0, 'Nama Nabi & Shahabat', [
      'Nabi Adam', 'Nabi Nuh', 'Nabi Ibrahim', 'Nabi Isma’il', 'Nabi Ishaq', 'Nabi Ya’qub', 'Nabi Dawud', 'Nabi Sulaiman', 'Nabi Ayyub', 'Nabi Yusuf', 'Nabi Musa', 'Nabi Harun', 'Nabi Zakariya', 'Nabi Yahya', 'Nabi Isa', 'Nabi Ilyas', 'Nabi Alyasa’', 'Nabi Idris', 'Nabi Yunus', 'Nabi Luth', 'Nabi Hud', 'Nabi Shalih', 'Nabi Syu’aib', 'Nabi Dzulkifli', 'Nabi Muhammad ﷺ',
      'Abu Bakar Ash-Shiddiq', 'Umar bin Khattab', 'Utsman bin Affan', 'Ali bin Abi Thalib', 'Zubair bin Awwam', 'Thalhah bin Ubaidillah', 'Abdurrahman bin Auf', 'Sa’ad bin Abi Waqash', 'Sa’id bin Zaid', 'Abu Ubaidah bin Jarrah', 'Khadijah', 'Zainab', 'Ruqayyah', 'Ummu Kultsum', 'Fatimah', 'Sumayyah'
    ]
    ),
    Category(1, 'Nama Keluarga',
        /*['Yahya', 'Rosmanah']),*/
      ['Yahya', 'Rosmanah', 'Abdul Matin', 'Nurul', 'Laela', 'Redy', 'Randy', 'Rizki', 'Maryam', 'Asiyah', 'Omah', 'Diyat', 'Karmini', 'Iin', 'Ridwan', 'Iis', 'Ai', 'Ika', 'Rahayu']),
    Category(2, 'Transportasi',
        ['Mobil', 'Motor', 'Pesawat', 'Bus', 'Sepeda', 'Kereta api', 'Kereta listrik', 'Becak', 'Truk', 'Delman', 'Helikopter', "Tank", 'Kapal Laut']),
    Category(3, 'Anggota Tubuh',
        ['Kepala', 'Wajah', 'Mata', 'Hidung', 'Telinga', 'Mulut', 'Gigi', 'Lidah', 'Leher', 'Bahu', 'Lengan', 'Siku', 'Tangan', 'Dada', 'Perut', 'Punggung', 'Pinggang', 'Panggul', 'Paha', 'Lutut', 'Kaki', 'Jantung', 'Paru-paru', 'Otak', 'Kulit']),
    Category(4, 'Warna',
        ['Biru', 'Merah muda', 'Hitam', 'Putih', 'Ungu', 'Kuning', 'Hijau', 'Merah', 'Abu-abu', ]),
    Category(5, 'Kegiatan',
        ['Menyapu', 'Bersepeda', 'Pantonim', 'Makan', 'Minum', 'Membantu Ibu', 'Terbang', 'Olahraga'])
  ];
}

GameSettings getDummyGameSettings(){
  return GameSettings(60);
}

