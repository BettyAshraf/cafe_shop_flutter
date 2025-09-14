import 'package:cafe/prov/api.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Control extends ChangeNotifier {
  int quantity1 = 0;
  int quantity2 = 0;

  void addQuantity1() {
    quantity1++;
    notifyListeners();
  }

  void addQuantity2() {
    quantity2++;
    notifyListeners();
  }
  TextEditingController username = new TextEditingController();
  TextEditingController email = new TextEditingController();
  TextEditingController password = new TextEditingController();
  Api api = Api();
  var regist = null; // b7fz feh al response body
  var check; //check if true al screen al b3dha law ghlaatt bydeny text
  String? taken;
  String baseUrl =
      "https://lightcoral-giraffe-475787.hostingersite.com/Coffee-Shop/public"; //sign in or up

  Future register() async {
    Object body = {
      'username': username.text,
      'email': email.text,
      'password': password.text,
      'password_confirmation': password.text,
    };
    
    try {
      regist = await api.register('$baseUrl/api/register', body);
    } catch (e) {
      print('error on catch $e');
    }

    print("regist $regist");
    print("regist $regist");
    print("regist $regist");

    notifyListeners();
  }

  String msg = 'success';
  changing() {
    msg = 'error';
    notifyListeners();
  }
}
