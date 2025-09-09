import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test_news_app/components/searchbar.dart';
import 'package:test_news_app/utils/myapi.dart';

Future<List> fetchtechnews() async {
  final response = await http.get(
    Uri.parse(my_Key.technology + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchentertainmentnews() async {
  final response = await http.get(
    Uri.parse(my_Key.entertainment + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchbusinessnews() async {
  final response = await http.get(
    Uri.parse(my_Key.business + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchgeneralnews() async {
  final response = await http.get(
    Uri.parse(my_Key.general + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchhealthnews() async {
  final response = await http.get(
    Uri.parse(my_Key.health + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchsportsnews() async {
  final response = await http.get(
    Uri.parse(my_Key.sports + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchsciencenews() async {
  final response = await http.get(
    Uri.parse(my_Key.science + my_Key.key+'&q=' + Searchfield.searchcontroller.text),
  );
  Map result = jsonDecode(response.body);
  print('Fetched');
  return (result['articles']);
}Future<List> fetchSearchNews(String query) async {
  final url = my_Key.everything + my_Key.key + '&q=' + Searchfield.searchcontroller.text;
  final response = await http.get(Uri.parse(url));
  final jsonData = jsonDecode(response.body);
  return jsonData['articles'];
}

