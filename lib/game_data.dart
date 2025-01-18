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
    Category(1, 'Nama Keluarga',
        ['Yahya', 'Rosmanah', 'Abdul Matin', 'Nurul', 'Laela', 'Redy', 'Randy', 'Rizki', 'Maryam', 'Asiyah']),
    Category(2, 'Transportasi',
        ['Mobil', 'Motor', 'Pesawat', 'Bus', 'Sepeda', 'Kereta api', 'Kereta listrik', 'Becak', 'Truk', 'Delman', 'Helikopter', "Tank", 'Kapal Laut']),
    Category(3, 'Anggota Tubuh',
        ['Doctor', 'Plumber', 'Engineer', 'Teacher']),
    Category(4, 'Plants', ['Cilantro', 'Mango']),
    Category(5, 'Places', ['Cairo', 'Paris'])
  ];
}

GameSettings getDummyGameSettings(){
  return GameSettings(60);
}

