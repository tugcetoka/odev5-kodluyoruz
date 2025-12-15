import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String nameSurname;
  final bool? isAdult; // tristate checkbox olduğu için bool?
  final bool isSmoker;
  final double cigPerDay; // slider double döndürür
  final String? selectedGender;

  const ResultPage({
    super.key,
    required this.nameSurname,
    required this.isAdult,
    required this.isSmoker,
    required this.cigPerDay,
    required this.selectedGender,
  });

  String get adultText {
    if (isAdult == null) return "Belirtilmemiş";
    return isAdult! ? "Evet" : "Hayır";
  }
  
  static const TextStyle _textStyle = TextStyle(fontSize: 18);
  static const SizedBox _gap = SizedBox(height: 10);
  Widget _line(String text) => Text(text, style: _textStyle);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Anket Sonucu"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _line("Ad Soyad: $nameSurname"),
            _gap,
            _line("Reşit Misiniz?: $adultText"),
            _gap,
            _line(
              "Sigara İçiyor Musunuz?: ${isSmoker ? "Evet" : "Hayır"}"),
            _gap,

            if (isSmoker)...[
              _line(
                "Günde Kaç Adet?: ${cigPerDay.round()}",),
              _gap,
            ],
            _line( "Cinsiyet: ${selectedGender ?? "Seçilmedi"}",
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Geri Dön"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
