import 'package:cars_vin/pages/CarInfoPage.dart';
import 'package:cars_vin/services/GetCarService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  TextEditingController controller = new TextEditingController();

  String error = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        child: Column(
          children: [
            const SizedBox(height: 100,),
            Container(
              
              child: Text("Введите VIN", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),)
              ),
            Container(
              margin: EdgeInsetsDirectional.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(width: 1, color: Colors.black)
              ),
              child: TextField(
                inputFormatters: [
                  TextInputFormatter.withFunction((oldValue, newValue) => TextEditingValue(text: newValue.text.toUpperCase(), selection: newValue.selection),)
                ],
                
                controller: controller,
                decoration: InputDecoration(

                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                hintText: "XXXXXXXXXXXXXXXXX",
              
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                
                
              
              ),
              ),
            ),
            Text(error, style: TextStyle(color: Colors.red,fontSize:18,fontWeight: FontWeight.w400),  ),
            GestureDetector(
              onTap: () async {
                if (controller.text.trim().length != 17){
                  setState(() {
                    error="Неверное количество символов";
                  });
                }else
                
                {Map<String, dynamic> car = await GetCarService().getCar(controller.text.trim()) ;
                if(car.isNotEmpty){
                  setState(() {
                    error="";
                  });
                  Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => CarInfoPage(car: car))
                );}else{
                  setState(() {
                    error="VIN не существует";
                  });
                }}
              }, 
              child: Material(
                borderRadius: BorderRadius.circular(30),
                elevation: 10,
                child: Container(
                
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  decoration: BoxDecoration(
                    color: Colors.indigoAccent,
                    borderRadius: BorderRadius.circular(30)
                  ),
                  child: Text("Найти информацию по VIN", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold), ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}