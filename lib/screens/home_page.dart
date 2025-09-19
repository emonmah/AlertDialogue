import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  MySnackBar(message, context){
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }
  MyAlertDialog(context){
    return showDialog(
        context: context,
        builder: (BuildContext context){
          return Expanded(
              child: AlertDialog(
                title: Text("Alert"),
                content: Text("Do you love me??"),
                actions: [
                  TextButton(onPressed: (){MySnackBar("Thank You My Love", context);Navigator.pop(context);}, child: Text("Yes")),
                  TextButton(onPressed: (){MySnackBar("Go to Hell", context);Navigator.pop(context);}, child: Text("No")),

                ],
              )
          );
          
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    final ButtonStyle btnStyle = ElevatedButton.styleFrom(
     // padding: EdgeInsets.all(-20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero
      ),
      backgroundColor: Colors.amber,
      foregroundColor: Colors.deepOrange,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("My App"),
        backgroundColor: Colors.deepOrange
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){MyAlertDialog(context);}, child: Text("click me"),style: btnStyle,),
      ),
    );
  }
}
