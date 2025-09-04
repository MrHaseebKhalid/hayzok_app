import "dart:async";

import "package:flutter/material.dart";
import "package:hayzok_app/widgets/my_dialog.dart";
import "package:velocity_x/velocity_x.dart";

class MyCard extends StatelessWidget {
  final int cardIndex;
  final String headingText;
  const MyCard({super.key, required this.headingText, required this.cardIndex});

  @override
  Widget build(BuildContext context) {
    return Align(
      child: InkWell(
        hoverDuration: Duration(milliseconds: 500),
        splashColor: const Color.fromARGB(255, 111, 46, 223),
        hoverColor: const Color.fromARGB(255, 59, 17, 133),
        borderRadius: BorderRadius.circular(12.0),
        onTap: () {
          Timer(Duration(milliseconds: 800), () {
            MyDialog.getInfoList(index: cardIndex);
            showDialog(
              barrierDismissible: false,
              context: context,

              builder: (context) {
                return PopScope(canPop: false, child: MyDialog(title: headingText));
              },
            );
          });
        },
        child: SizedBox(
          height: 140.0,
          width: 140.0,
          child: Card(
            shadowColor: const Color.fromARGB(255, 161, 111, 255),
            color: const Color.fromARGB(255, 21, 6, 47),
            elevation: 4.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  headingText,
                  softWrap: true,
                  style: TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.w800,
                    fontSize: 16.0,
                  ),
                ),
              ],
            ).p2(),
          ),
        ),
      ),
    );
  }
}
