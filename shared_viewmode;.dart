import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier{
  bool islogged=false;
  String? username;

  bool get load=>islogged;
  String? get Name=>username;

  Future<void> loaded() async{
    SharedPreferences pref= await SharedPreferences.getInstance();
     islogged=pref.getBool('load')??false;
     username=pref.getString('Name');
     notifyListeners();
  }
     Future<void> saved(String text) async{
      final pref=await SharedPreferences.getInstance();
      pref.setBool('load', true);
      pref.setString('Name', 'name');
      islogged=true;
      notifyListeners();
     }
      Future<void> logout() async{
        final pref=await SharedPreferences.getInstance();
        await pref.clear();
        islogged=false;
        username=null;
        notifyListeners();
      }

     }






