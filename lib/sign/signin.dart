import 'package:cafe/prov/prov.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() {
    return _Signinstate();
  }
}

class _Signinstate extends State<Signin> {
  // String msg = 'success';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset('assets/images/sec.jpg', fit: BoxFit.fill),
          ),

          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.4),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 50),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 50),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 160, 104, 57),
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person, color: Colors.white),
                          label: Text(
                            'Enter Username',
                            style: TextStyle(color: Colors.white),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 160, 104, 57),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock, color: Colors.white),
                        suffixIcon: Icon(
                          Icons.remove_red_eye,
                          color: Colors.white,
                        ),
                        label: Text(
                          'Enter Password',
                          style: TextStyle(color: Colors.white),
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.only(left: 200),
                    child: InkWell(
                      onTap: () {},
                      child: Text(
                        'Forgot password',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Consumer<Control>(
                    builder: (context, value, child) {
                      return MaterialButton(
                        onPressed: () {
                          value.msg = 'error';
                          print(value.msg);
                          value.changing();
                          Navigator.of(context).pushReplacementNamed('Home');
                        },
                       child: Text('Home'),
                      );
                    },
                  ),

                  Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('signinn');
                          },
                          style: ElevatedButton.styleFrom(
                            side: BorderSide(color: Colors.white, width: 1),
                            backgroundColor: Colors.amber,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            'Sign in',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      Stack(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 79, bottom: 10),
                            width: 39,
                            height: 39,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 160, 104, 57),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),

                          Transform.translate(
                            offset: Offset(
                              3, //bt7rk llymen
                              -8, //btt7rk lfo2
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 65),
                              child: Image.asset(
                                'assets/images/coffee.png',
                                height: 40,
                                width: 60,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
// Consumer<Control>(
//                       builder: (context, value, child) {
//                         return Text(
//                           '${value.msg}',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold
//                           ),
//                         );
//                       }
//                     ),

                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 60),
                        child: Text(
                          'Not Registered',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      Icon(
                        Icons.arrow_right_alt,
                        color: Colors.white,
                        size: 80,
                      ),

                      Container(
                        padding: EdgeInsets.only(right: 30),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('Signup');
                          },
                          style: ElevatedButton.styleFrom(
                            side: BorderSide(color: Colors.white, width: 1),
                            backgroundColor: Colors.amber,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                            ),
                          ),
                          child: Text(
                            'Sign up',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
