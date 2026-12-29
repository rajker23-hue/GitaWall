import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/reflection.dart';
class Content {
 static Future<List<Reflection>> load() async {
  final j=jsonDecode(await rootBundle.loadString('assets/data/daily_reflections.json')) as Map<String,dynamic>;
  return (j['reflections'] as List).map((e)=>Reflection.fromJson(e)).toList();
 }
}
