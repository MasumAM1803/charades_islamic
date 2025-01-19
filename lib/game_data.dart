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
    Category(0, 'Nama Nabi', [
      'Nabi Adam', 'Nabi Nuh', 'Nabi Ibrahim', 'Nabi Isma’il', 'Nabi Ishaq', 'Nabi Ya’qub', 'Nabi Dawud', 'Nabi Sulaiman', 'Nabi Ayyub', 'Nabi Yusuf', 'Nabi Musa', 'Nabi Harun', 'Nabi Zakariya', 'Nabi Yahya', 'Nabi Isa', 'Nabi Ilyas', 'Nabi Alyasa’', 'Nabi Idris', 'Nabi Yunus', 'Nabi Luth', 'Nabi Hud', 'Nabi Shalih', 'Nabi Syu’aib', 'Nabi Dzulkifli', 'Nabi Muhammad ﷺ']
    ),
    Category(1, 'Nama Shahabat', [
      'Abu Bakar Ash-Shiddiq', 'Umar bin Khattab', 'Utsman bin Affan', 'Ali bin Abi Thalib', 'Zubair bin Awwam', 'Thalhah bin Ubaidillah', 'Abdurrahman bin Auf', 'Sa’ad bin Abi Waqash', 'Sa’id bin Zaid', 'Abu Ubaidah bin Jarrah', 'Khadijah', 'Zainab', 'Ruqayyah', 'Ummu Kultsum', 'Fatimah', 'Sumayyah']
    ),
    Category(2, 'Transportasi',
        ['Mobil', 'Motor', 'Pesawat', 'Bus', 'Sepeda', 'Kereta api', 'Kereta listrik', 'Becak', 'Truk', 'Delman', 'Helikopter', "Tank", 'Kapal Laut']),
    Category(3, 'Anggota Tubuh',
        ['Kepala', 'Wajah', 'Mata', 'Hidung', 'Telinga', 'Mulut', 'Gigi', 'Lidah', 'Leher', 'Bahu', 'Lengan', 'Siku', 'Tangan', 'Dada', 'Perut', 'Punggung', 'Pinggang', 'Panggul', 'Paha', 'Lutut', 'Kaki', 'Jantung', 'Paru-paru', 'Otak', 'Kulit']),
    Category(4, 'Alat Makan & Memasak',
        ['Sendok', 'Garpu', 'Pisau', 'Panci', 'Spatula', 'Sumpit', 'Mangkuk', 'Blender', 'Saringan', 'Cetakan Es Batu', 'Teko', 'Botol', 'Gelas', 'Mug', 'Piring', 'Serbet' ]),
    Category(5, 'Alat Mandi',
        ['Sabun mandi', 'Sabun muka', 'Pasta gigi', 'Sikat gigi', 'Masker wajah', 'Shampoo', 'Handuk', 'Shower', 'Gayung', 'Ember', 'Bak', 'Sabun tangan', 'Toilet']),
    Category(6, 'Peralatan Rumah',
        ['Kasur', 'Guling', 'Bantal', 'Lemari', 'TV', "WIFI", 'Sprei', 'Cermin', 'Kursi', 'Sofa', 'Meja', 'Tempat Sampah', 'Pintu', 'Jendela', 'Gorden', 'Sapu', 'Kulkas']),
    Category(7, 'Binatang Darat',
        ['Monyet', 'Kuda', 'Semut', 'Cicak', 'Kucing', 'Bebek', 'Kuda Zebra', 'Beruang', 'Banteng', 'Ayam', 'Ulat', 'Ular', 'Anjing', 'Gajah', 'Katak', 'Rusa', 'Tokek', 'Hamster', 'Kelinci', 'Serigala', 'Singa', 'Harimau', 'Kadal', 'Serigala']),
    Category(8, 'Binatang Laut (Air)',
        ['Hiu', 'Udang', 'Lobster', 'Kepiting', 'Kuda Laut', 'Lumba-lumba', 'Ikan Paus', 'Gurita', 'Duyung', 'Bintang Laut', 'Ubur-ubur', 'Cumi-cumi', 'Penyu', 'Anjing Laut', 'Kura-kura', 'Kerang', 'Ular laut', 'Koral']),
    Category(9, 'Binatang Terbang (Udara)',
        ['Kupu-kupu', 'Lebah', 'Burung Merpati', 'Burung Elang', 'Rajawali', 'Capung', 'Kelelawar', 'Kecoa Terbang', 'Kunang-kunang', 'Laron', 'Kepik', 'Burung Hantu', 'Flamingo', 'Burung Merak']),
    Category(10, 'Nama Keluarga',
        /*['Yahya', 'Rosmanah']),*/
        ['Yahya', 'Rosmanah', 'Abdul Matin', 'Nurul', 'Laela', 'Redy', 'Randy', 'Rizki', 'Maryam', 'Asiyah', 'Omah', 'Diyat', 'Karmini', 'Iin', 'Ridwan', 'Iis', 'Ai', 'Ika', 'Rahayu']),
    Category(11, 'Aktifitas',
        ['Menyapu', 'Bersepeda', 'Pantonim', 'Makan', 'Minum', 'Membantu Ibu', 'Terbang', 'Olahraga', 'Dakwah', 'Mengajar', 'Menulis', 'Menyapa', 'Tidur', 'Kentut', 'Buang Air Besar', 'Buang Air Kecil', 'Pingsan', 'Ngorok', 'Menanam', 'Mengaji', 'Belajar', 'Sedih', 'Marah', 'Senang']),

  ];
}

GameSettings getDummyGameSettings(){
  return GameSettings(60);
}

