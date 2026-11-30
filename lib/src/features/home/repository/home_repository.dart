import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HomeRepository {
  static Future<List> getUzumMarketProjects() async {
    try {
      final response = await http.get(
        Uri.parse('https://6b0989b46a4ecd58b007886a.mockapi.io/UzumProjeckt'),
      );

      print('Afitsant keldi ${response.statusCode}');


      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        throw HttpException(response.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }

  static Future<List> deleteUzumMarketProject(String id) async {
    try {
      final responses = await http.delete(
        Uri.parse('https://6b0989b46a4ecd58b007886a.mockapi.io/UzumProjeckt/$id'),
      );
      if (responses.statusCode >= 200 && responses.statusCode < 300) {
        return json.decode(responses.body);
      } else {
        throw HttpException(responses.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }
}
