import 'package:currency_converter/currency_converter_cuppertino_page.dart';
import 'package:currency_converter/currency_converter_material_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


void main(){
  runApp(Cupertino_app());
}

//state

//1.material design
//2 

class Myapp extends StatelessWidget{
   const Myapp({super.key}); 

   @override
   Widget build(BuildContext context){
    return MaterialApp(
      home: CurrencyCoverterCuppertinoApp()
    );
}
}

class Cupertino_app extends StatelessWidget {
  const Cupertino_app({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      home: CurrencyConverterMaterialPage()
    );
  }
}