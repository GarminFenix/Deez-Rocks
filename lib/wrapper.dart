import 'package:deez_nuts_build_1/landscreen.dart';
import 'package:deez_nuts_build_1/myuser.dart';
import 'package:deez_nuts_build_1/screen5.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {

    final wuser = Provider.of<MyUser?>(context);
    print('Current wuser: $wuser');               // debugging
    

    // return either Screen 5 (Home) or Landscreen (Authenticate)
    if (wuser == null) {    
      return LandScreen();                               
      } else {
      return Screen5(uid: wuser.uid!); // pass the uid to Screen5
      
    }
  }
}