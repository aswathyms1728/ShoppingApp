import 'dart:developer';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NewScreen extends StatelessWidget {
  const NewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
   // log("Height of device ${size.height}");
   // log("Width of device ${size.width}");

    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          //ee layoutbuilder is scaffold. so it is the width of ddevice
          double width=constraints.maxWidth;
          return GridView.builder(
            itemCount: 6,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //  crossAxisCount: 3,----> raw il 3 element/box display
              //width 600 max for mobile device
              //heightvalue.h ,widthvalue.w
              //fontsizevalue.sp
              //.w,.h,.sp +ethoke eth devicente ayalum athu anusarich varum
              crossAxisCount: width > 600 ? 6 :3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                color: RandomColor.getColor(),
              );
            },  // ← removed extra semicolon here
          );

          // child: Container(
          //   width: size.width,
          //   height: size.height,
          //   color: Colors.blue,
          //   //layoutbuilder-- parent widget width and height.scaffoldil kodutha deviceinte h and w akum
          //   child: LayoutBuilder(
          //     builder: (BuildContext context, BoxConstraints constraints) {
          //       if (constraints.maxWidth < 600) {
          //         return Text('Screen is narrow');
          //       } else {
          //         return Text('Screen is wide');
          //       }
          //     },
          //   ),
          //
          //
          // ),
        },

      ),

    );
  }
}


class RandomColor {
  static final Random _random = Random();

  /// returns a random color each time
  static Color getColor() {
    return Color.fromARGB(
      255,
      _random.nextInt(256),
      _random.nextInt(256),
      _random.nextInt(256),
    );
  }
}