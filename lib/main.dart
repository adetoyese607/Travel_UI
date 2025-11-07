// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
           
              decoration: BoxDecoration(
              
                image: DecorationImage(image: AssetImage('assets/Tourist.PNG'),
                fit: BoxFit.cover
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    colors: [
                    Colors.black.withOpacity(.6),
                    Colors.black.withOpacity(.3),
                  ]),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('What you would like to find?',style: TextStyle(
                      color: Colors.white, fontSize: 30,fontWeight: FontWeight.bold

                    ),),
                    SizedBox(height: 30,),
                    Container(
                      height: 50,
                     margin: EdgeInsets.symmetric(horizontal: 50),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(top: 10),

                          border:InputBorder.none ,
                          prefixIcon: Icon(Icons.search),
                          hint: Text('Search for cities, places....', style: TextStyle(color: Colors.grey[400]),)
                        ),
                      ),
                    ),
                    SizedBox(height: 30,)
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Best Destination', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800]),),
                SizedBox(
                  height: 20,
                ),
                Container(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      PhotoWidget(imagetext: 'assets/images.jpeg', title: 'Canada'),
                    PhotoWidget(imagetext: 'assets/image2.jpg', title: 'Italy'),
                    PhotoWidget(imagetext: 'assets/image3.jpeg', title: 'America'),
                    PhotoWidget(imagetext: 'assets/image4.jpeg', title: 'Paris'),
                    ],
                  ),
                ),
                   SizedBox(
                  height: 20,
                ),
                
                    Text('Best Hotels', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800]),),
                SizedBox(
                  height: 20,
                ),
                 Container(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      PhotoWidget(imagetext: 'assets/image5.jpeg', title: 'Canada'),
                    PhotoWidget(imagetext: 'assets/images.jpeg', title: 'Italy'),
                    PhotoWidget(imagetext: 'assets/Tourist.png', title: 'America'),
                    PhotoWidget(imagetext: 'assets/image2.jpg', title: 'Paris'),
                    ],
                  ),
                ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class PhotoWidget extends StatelessWidget {
  const PhotoWidget({
    super.key, required this.imagetext, required this.title,
  });
  final String imagetext;
  final String title;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 1/1.1,
    child: Container(
      margin: EdgeInsets.only(right: 10),
    decoration: BoxDecoration(
      image: DecorationImage(image: AssetImage(imagetext), fit: BoxFit.cover)
    ,borderRadius: BorderRadius.circular(20),
    ),
    child: Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.bottomRight,
          colors:[
          Colors.black.withOpacity(0.2),
          Colors.black.withOpacity(.4)
        ])
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(title, style: TextStyle(color: Colors.white, fontSize: 16),),
      ),
    ),
    ),
    )
    ;
  }
}
