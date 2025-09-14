import 'package:cafe/prov/prov.dart';
import 'package:cafe/shop/add.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<StatefulWidget> createState() => _Shop();
}

class _Shop extends State<Shop> {
  int quantity1 = 0;
  int quantity2 = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(14),
              child: Form(
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      label: Text(
                        'Search coffee',
                        style: TextStyle(color: Colors.white),
                      ),
                      icon: Icon(Icons.search, color: Colors.black, size: 30),
                    ),
                  ),
                ),
              ),
            ),

            ListTile(
              title: Text(
                '    hi , naachi',
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Lora',
                  fontSize: 30,
                ),
              ),
              subtitle: Text(
                '        Turpis dui amet amet vel diam \n        eget magna tellus.',
                style: TextStyle(color: Colors.black),
              ),
              trailing: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage('assets/images/girl.jpg'),
              ),
            ),

            Container(
              width: double.infinity,
              color: Color.fromARGB(255, 181, 139, 104),
              padding: EdgeInsets.all(20),
              child: Container(
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage('assets/images/screen4.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Buy one get one\n       free',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontFamily: 'Lora',
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
            SingleChildScrollView(
                scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                      SizedBox(width: 14),
                  // First Coffee option
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Add(
                            image: 'assets/images/Cappucino.jpg',
                            name: 'Cappucino',
                            text: 'oat milk',
                            price: '4.00',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 181, 139, 104),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Container(
                      width: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/Cappucino.jpg',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                         SizedBox(width: 30),

                          Text(
                            'Cappuccino',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'oat milk',
                            style: TextStyle(color: Colors.white),
                          ),

                          Row(
                            children: [
                              Text(
                                '\$4.00',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.add, color: Colors.white),
                                  onPressed: () {
                                    context.read<Control>().addQuantity1();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 30),

                  //  Second Coffee option
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Add(
                            image: 'assets/images/cappuc.jpg',
                            name: 'Latte',
                            text: 'no suger',
                            price: '3.90',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 181, 139, 104),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Container(
                      width: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                image: AssetImage('assets/images/cappuc.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),

                          Text(
                            'Cappuccino',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'oat milk',
                            style: TextStyle(color: Colors.white),
                          ),

                          Row(
                            children: [
                              Text(
                                '\$3.90',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.add, color: Colors.white),
                                  onPressed: () {
                                    context.read<Control>().addQuantity2();
                                  },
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
            ),
          ],
        ),
      ),
    );
  }
}
