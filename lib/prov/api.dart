import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  register(String url, Object body) async {
    Uri urlll = Uri.parse(url);
    var response = await http.post(
      //post ab3t data lel back (byst2bl al data 3ndo)
      urlll,
      body: body,
    ); //bystlm al data fe url (url feh title w headers w body)
    var responsebody; //byakhod al goz2 al 3yzah al howa al body

      responsebody = jsonDecode(response.body);

    return responsebody;
  }
}
