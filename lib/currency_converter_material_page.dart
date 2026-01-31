//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
    //CurrencyConverterMaterialPage
class CurrencyConverterMaterialPage extends StatefulWidget{
  const CurrencyConverterMaterialPage({super.key});
  @override
  State createState() => _CurrencyConverterMarterialPageState();
}

class _CurrencyConverterMarterialPageState extends State{
   double result =0;
   final TextEditingController textEditingController=TextEditingController();
   @override
   Widget build(BuildContext context){
      final border=OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 1.0,
                      style:BorderStyle.solid, 
                    ),
                    borderRadius: BorderRadius.circular(15), 
                  );
       return  Scaffold(
         appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 95, 122, 133),
          title: Text('currency converter app', style: TextStyle(
            color: Colors.white,
          ),),
          centerTitle: true,
         ),
         backgroundColor: Color.fromARGB(255, 95, 122, 133),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Text('${result.toStringAsFixed(0)}',style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                  ),
                
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  top: 50,
                ),
                child: TextField(
                  controller: textEditingController,
                  style: const TextStyle(
                    color: Colors.black, 
                  ),
                  decoration: InputDecoration(
                    hintText: 'from dinar to usd',
                    hintStyle: const TextStyle(
                      color: Color.fromARGB(255, 43, 61, 69),
                    ),
                    prefixIcon: const Icon(Icons.money_off_csred ),
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: border,
                    enabledBorder:border,
                  ),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                top: 1,
                right: 10,
                left: 10,
                bottom: 10,
                ),
                child: TextButton(
                  onPressed: (){
                  setState(() {
                    result=double.parse(textEditingController.text)*210;
                  });
                }, 
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(255, 3, 3, 3)),
                       foregroundColor: WidgetStatePropertyAll(Colors.white),
                       minimumSize: WidgetStatePropertyAll(Size(double.infinity,50)) ,
                       shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),
                   ),
                
                child: const Text('convert')
                ),
              )
            ],
          ),
        )
         
      ) ;
   }
}
