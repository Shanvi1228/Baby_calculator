import 'package:flutter/material.dart';

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  @override
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  double? result;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen,
      appBar: AppBar(backgroundColor: Colors.amber,
        title: Text(" BABYY CALCULATOR ", style: TextStyle(color: Colors.black87),),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: InkWell(
              onTap:
                  () {
                print("meow");
              },
              child: Icon(Icons.add, color: Colors.black,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: InkWell(
              onDoubleTap: () {
                print("hehe");
              },
              child: Icon(Icons.access_time_filled, color: Colors.black,
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              //CircleAvatar(backgroundImage: AssetImage("assets/meow.jpg"),),
              Image.asset("meow.jpg", height: 100,width: 100,),
              SizedBox(height: 15,),
             // Image.network()
              Container(
                  height: 300,
                  width: 400,
                  color: Colors.white,
                  child: Center(
                    child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: num1,
                          decoration: InputDecoration(hintText: "Enter 1st number " , border: OutlineInputBorder()
                        ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: num2,
                          decoration: InputDecoration(hintText: "Enter 2nd number " , border: OutlineInputBorder()
                        ),
                        ),
                      ),
                      SizedBox(height: 30,),
                      Row( mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                      ElevatedButton(onPressed: (){
                       double? no1 = double.tryParse(num1.text);// with datatype we use "?"
                       double? no2 = double.tryParse(num2.text);
                       //result = (no1! + no2!); // with variables we use "!"
                        setState(() {
                          result = (no1! + no2!);
                        });
                      }, child: Text(" + ")),
                        ElevatedButton(onPressed: (){
                          double? no1 = double.tryParse(num1.text);// with datatype we use "?"
                          double? no2 = double.tryParse(num2.text);
                          setState(() {
                            result = (no1! * no2!);
                          });
                        }, child: Text(" * ")),
                      ]
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(onPressed: (){
                            double? no1 = double.tryParse(num1.text);// with datatype we use "?"
                            double? no2 = double.tryParse(num2.text);

                            setState(() {
                              result = (no1! - no2!);
                            });
                          }, child: Text( " - ")),
                          ElevatedButton(onPressed: (){
                            double? no1 = double.tryParse(num1.text);// with datatype we use "?"
                            double? no2 = double.tryParse(num2.text);
                            setState(() {
                              result = (no1! / no2!);
                            });
                          }, child: Text(" / ")),
                        ]
                      ),
                      SizedBox(height: 18,),
                      Text("OUTPUT : $result" ,),
                    ],
                  ),
                  )
              ),
            ],
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
        children: [
            DrawerHeader(decoration: BoxDecoration(color: Colors.lightGreen),
            child: Column(
            children: [
              CircleAvatar(
            backgroundImage: AssetImage("meow.jpg"),
                maxRadius: 40,
        ),
              Text("Shanvi Agnihotri", style: TextStyle(color: Colors.black45),),
              Text("shanvi.agnihotri@2202.gmail.com"),
          ],
        ),
    ),
          ListTile(
            title: Text("Home"),
            leading: Icon(Icons.home),
            trailing: Icon(Icons.arrow_right_outlined),
          ),
          Divider(),
          ListTile(
            title: Text("About us"),
            leading: Icon(Icons.add_call),
            trailing: Icon(Icons.arrow_right_outlined),
          ),
          Divider(),
          ListTile(
            title: Text("History"),
            leading: Icon(Icons.access_time_filled),
            trailing: Icon(Icons.arrow_right_outlined),
          ),
    ],
    )),
    );
  }
}

