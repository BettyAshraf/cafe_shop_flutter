import 'package:flutter/material.dart';

class Done extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Done();
  }
}

class _Done extends State<Done> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 400, top: 24),
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Icon(Icons.arrow_back, size: 40, color: Colors.black),
            ),
          ),
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 80, left: 90, right: 90),
              width: 490,
              height: 200,
              decoration: BoxDecoration(
                color: Color.fromARGB(160, 104, 57, 1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Center(
                child: Text(
                  'Your order was  \n       taken  \n  succesfully ',
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
              ),
            ),
          ),

          Container(
            width: 500,
            height: 300,
            child: Image.asset('assets/images/girl2.png'),
          ),
          SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushNamed('skip');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 231, 160, 37),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            child: Text('Skip', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
