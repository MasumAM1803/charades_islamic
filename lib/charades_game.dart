import 'package:flutter/material.dart';
import 'game_data.dart';
import 'guessing_words.dart';



class CharadesGameApp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _CharadesGameState();
  }
}

class _CharadesGameState extends State<CharadesGameApp> {
  List _wordCategories = getDummyCategories();
  var _gameSettings = getDummyGameSettings();


  void openCategory(Category selectedCategory, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => GuessingWordsWidget(category: selectedCategory, startTime: _gameSettings.wordsTimerInSec, key: null,)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        home: Scaffold(
          appBar: AppBar(
            title: Text('Kategori',
                style: TextStyle(fontSize: 28, color:Colors.black , fontStyle: FontStyle.normal, fontWeight: FontWeight.bold )
            ),
          ),
          body: GridView.builder(
            itemCount: _wordCategories.length,
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 280,
              childAspectRatio: 3 / 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  openCategory(_wordCategories[index], context);
                },
                child: Container(
                  decoration: BoxDecoration( borderRadius: BorderRadius.circular(20.0), color: _wordCategories[index].name == 'Aktifitas' ? Colors.green : Colors.blue),
                  height: 50,
                  width: 50,
                  margin: EdgeInsets.all(10.5),
                  alignment: Alignment.center,
                  child:
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Text('${_wordCategories[index].name}',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 26, color:Colors.white , fontStyle: FontStyle.normal, fontWeight: FontWeight.bold),
                      ),
                    )
                ));
            })));
  }
}