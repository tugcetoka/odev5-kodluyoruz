import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'result_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool? _isAdult = false;
  bool _isSmoker = false;
  double _cigPerDay = 0;
  final List<String> _genderOptions = ['Kadın', 'Erkek'];
  String? _selectedGender;
  bool _showResults = false;

  String nameSurname = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (innerContext) => Scaffold(
          appBar: AppBar(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            title: Text(
              'Ödev 5 - Kişilik Anketi ve Sonuç Sayfası',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextField(
                    onChanged: (_nameSurname) {
                      setState(() {
                        nameSurname = _nameSurname;
                      });
                    },
                    decoration: InputDecoration(
                      border: UnderlineInputBorder(),
                      labelText: 'Ad Soyad',
                      labelStyle: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                SizedBox(height: 40),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Reşit Misiniz?',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      Checkbox(
                        tristate: true,
                        value: _isAdult,
                        onChanged: (bool? value) {
                          setState(() {
                            _isAdult = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Sigara iciyor musunuz?',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      Switch(
                        value: _isSmoker,
                        onChanged: (bool value) {
                          setState(() {
                            _isSmoker = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(20),
                  child: Visibility(
                    visible: _isSmoker,
                    child: Text(
                      'Gunde kac adet sigara içtiğinizi belirtiniz',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                Visibility(
                  visible: _isSmoker,
                  child: Slider(
                    value: _cigPerDay,
                    min: 0,
                    max: 40,
                    divisions: 30,
                    label: _cigPerDay.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _cigPerDay = value;
                      });
                    },
                  ),
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Lütfen cinsiyetinizi seçiniz:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: DropdownButton<String>(
                        value: _selectedGender,
                        hint: Text('Cinsiyet seçin'),
                        isExpanded: true,
                        items: _genderOptions
                            .map(
                              (g) => DropdownMenuItem<String>(
                                value: g,
                                child: Text(g),
                              ),
                            )
                            .toList(),
                        onChanged: (String? value) {
                          setState(() {
                            _selectedGender = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40),

                Center(
                  child: Column(
                    children: [
                      CupertinoButton.filled(
                        onPressed: () {
                          // İstersen burada basit doğrulama yapabilirsin
                          if (nameSurname.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Lütfen Ad Soyad giriniz."),
                              ),
                            );
                            return;
                          }

                          Navigator.push(
                            innerContext,
                            MaterialPageRoute(
                              builder: (_) => ResultPage(
                                nameSurname: nameSurname,
                                isAdult: _isAdult,
                                isSmoker: _isSmoker,
                                cigPerDay: _cigPerDay,
                                selectedGender: _selectedGender,
                              ),
                            ),
                          );
                        },
                        child: const Text('Bilgileri yazdir'),
                      ),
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
}
