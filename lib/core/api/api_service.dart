import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/app_exceptions.dart';

class ApiService {
  Future<dynamic> getApi(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");

      switch (response.statusCode) {
        case 200:
          return json.decode(response.body);

        case 401:
          throw FetchDataException("Invalid API key");

        case 429:
          throw FetchDataException("API limit exceeded");

        default:
          throw FetchDataException(
              "Error occurred: ${response.statusCode}");
      }
    } catch (e) {
      throw FetchDataException(e.toString());
    }
  }
}
