import 'package:flutter/material.dart'; //UI Library

void main() => runApp(MyApp()); //AppEntry point

class MyApp extends StatelessWidget { //A widget w/ no changes of data or pure display

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstScreen()
    );
  }
}
class FirstScreen extends StatelessWidget{

 @override
  Widget build(BuildContext context) { // describe what to show
  return Scaffold(
     appBar: AppBar(title: Text('My First App')),
      body:Center(
         child: Column( //vertical layout
          mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Icon(Icons.star,size: 40),
             SizedBox(height: 10),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [
                 Icon(Icons.heart_broken),
                 Icon(Icons.disc_full),
               ],
             ),
             SizedBox(height: 10),
             Text('Hello be'),
             SizedBox(height: 10),
             ElevatedButton(onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Secondscreen()),
                );
             }, 
             child: Text('Go to second screen'),
             ),
           ],
         ),
      ), 
   );
  }
 }

class Secondscreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop (context), child: Text('Go back'),
        )
      ),
    );
  }
}