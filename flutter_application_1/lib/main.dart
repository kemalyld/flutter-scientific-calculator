import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const HesapMakinesiApp());
}

class HesapMakinesiApp extends StatelessWidget {
  const HesapMakinesiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hesap Makinesi',
      theme: ThemeData.dark(),
      home: const AnaEkran(),
    );
  }
}

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  String _girdi = "0";
  String _sonuc = "0";

  void _tusaBasildi(String tus) {
    setState(() {
      if (tus == "C") {
        _girdi = "0";
        _sonuc = "0";
      } else if (tus == "⌫") {
        _girdi = _girdi.substring(0, _girdi.length - 1);
        if (_girdi.isEmpty) {
          _girdi = "0";
        }
      } else if (tus == "=") {
        _islemiCoz();
      } else {
        if (_girdi == "0") {
          _girdi = tus;
        } else {
          _girdi += tus;
        }
      }
    });
  }

  void _islemiCoz() {
    String islem = _girdi;
    
    // x ve ÷ işaretlerini paketin anlayacağı formata çevirme
    islem = islem.replaceAll('×', '*');
    islem = islem.replaceAll('÷', '/');

    try {
      Parser p = Parser();
      Expression exp = p.parse(islem);
      ContextModel cm = ContextModel();
      double deger = exp.evaluate(EvaluationType.REAL, cm);
      
      setState(() {
        _sonuc = deger.toString();
        _girdi = _sonuc; 
      });
    } catch (e) {
      setState(() {
        _sonuc = "Hata";
      });
    }
  }

  Widget _butonOlustur(String metin, Color arkaPlan, Color yaziRengi, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: arkaPlan,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20.0),
          ),
          onPressed: () => _tusaBasildi(metin),
          child: Text(
            metin,
            style: TextStyle(fontSize: 20.0, color: yaziRengi, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Hesap Makinesi', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24.0),
              child: Text(
                _girdi,
                style: const TextStyle(fontSize: 48.0, color: Colors.white),
              ),
            ),
          ),
          
          Expanded(
            flex: 5,
            child: Column(
              children: [
                Row(children: [
                  _butonOlustur("sin(", Colors.blueGrey, Colors.white),
                  _butonOlustur("cos(", Colors.blueGrey, Colors.white),
                  _butonOlustur("tan(", Colors.blueGrey, Colors.white),
                  _butonOlustur("log(", Colors.blueGrey, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("sqrt(", Colors.blueGrey, Colors.white),
                  _butonOlustur("^", Colors.blueGrey, Colors.white),
                  _butonOlustur("(", Colors.blueGrey, Colors.white),
                  _butonOlustur(")", Colors.blueGrey, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("7", Colors.grey[850]!, Colors.white),
                  _butonOlustur("8", Colors.grey[850]!, Colors.white),
                  _butonOlustur("9", Colors.grey[850]!, Colors.white),
                  _butonOlustur("÷", Colors.orange, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("4", Colors.grey[850]!, Colors.white),
                  _butonOlustur("5", Colors.grey[850]!, Colors.white),
                  _butonOlustur("6", Colors.grey[850]!, Colors.white),
                  _butonOlustur("×", Colors.orange, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("1", Colors.grey[850]!, Colors.white),
                  _butonOlustur("2", Colors.grey[850]!, Colors.white),
                  _butonOlustur("3", Colors.grey[850]!, Colors.white),
                  _butonOlustur("-", Colors.orange, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("0", Colors.grey[850]!, Colors.white, flex: 2),
                  _butonOlustur(".", Colors.grey[850]!, Colors.white),
                  _butonOlustur("⌫", Colors.redAccent, Colors.white),
                  _butonOlustur("+", Colors.orange, Colors.white),
                ]),
                Row(children: [
                  _butonOlustur("C", Colors.redAccent, Colors.white, flex: 1),
                  _butonOlustur("=", Colors.green, Colors.white, flex: 1),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}