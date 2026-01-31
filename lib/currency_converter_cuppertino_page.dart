import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CurrencyCoverterCuppertinoApp extends StatefulWidget {
 const CurrencyCoverterCuppertinoApp({super.key});

  @override
  State<CurrencyCoverterCuppertinoApp> createState() => _Currency_coverter_cuppertino_appState();
}

class _Currency_coverter_cuppertino_appState extends State<CurrencyCoverterCuppertinoApp> {
  
    double result =0;
   final TextEditingController textEditingController=TextEditingController();
   
  @override
  Widget build(BuildContext context) {
    
    return CupertinoPageScaffold(
         navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.systemGrey,
          middle: Text('currency converter app', style: TextStyle(
            color: Colors.white,
          ),),
         ),
         backgroundColor: Color.fromARGB(255, 95, 122, 133),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Text('$result',style: const TextStyle(
                     fontSize: 20,
                    color: CupertinoColors.extraLightBackgroundGray,
                    decoration: TextDecoration.none,
                  ),
                  ),
                
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  top: 50,
                ),
                child: CupertinoTextField(
                  controller: textEditingController,
                  style: const TextStyle(
                    color: Colors.black, 
                  ),
                  placeholder: 'enter the amount in DA',
                  prefix: Icon(CupertinoIcons.money_dollar),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(10),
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