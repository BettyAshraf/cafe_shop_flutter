import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Home();
  }
}

class _Home extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 8, 5),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              //3ashan admg al swra m3 al background
              ShaderMask(
                shaderCallback:
                    (Rect bounds) //7gm al tdreg bounds(nafs 7gm al swra)
                    {
                      return LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white,
                          Colors.transparent, 
                        ],
                        stops: [0.7, 1.0],
                      ).createShader(bounds);
                    },
                blendMode: BlendMode.dstIn,
                //image
                child: Image.asset(
                  'assets/images/cafe.jpg',
                  width: double.infinity,
                  height: 500,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Column(
                  children: [
                    Text(
                      'Lets, get some',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontFamily: 'Lora',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Text(
            'coffee',
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontFamily: 'Lora',
            ),
          ),
          Text(
            'The best grain, the finest roast,\n the powerful flavor.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),

          SizedBox(height: 33),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('signin');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                'Get Started',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
