import "package:flutter/material.dart";
import "package:hayzok_app/backend/my_info.dart";
import "package:velocity_x/velocity_x.dart";

class MyDialog extends StatelessWidget {
  final String title;
  static List<String> firstList = [];
  static List<String> secondList = [];
  static List<String> thirdList = [];
  const MyDialog({super.key, required this.title});

  static getInfoList({required int index}) {
    firstList.clear();
    secondList.clear();
    thirdList.clear();
    firstList = MyInfo.infoList[index].keysList();
    thirdList = MyInfo.infoList[index].valuesList();
    var a = 0;
    while (a < MyInfo.infoList[index].length) {
      secondList.add(":");
      a++;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      elevation: 5.0,
      shadowColor: Colors.white,
      title: Align(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: const Color.fromARGB(255, 71, 13, 172),
          ),
          child: Text(title),
        ).wh(200, 50),
      ),
      titleTextStyle: TextStyle(
        shadows: [
          Shadow(blurRadius: 5.0, color: Color.fromARGB(255, 190, 92, 255)),
        ],
        color: const Color.fromARGB(255, 255, 203, 46),
        fontWeight: FontWeight.w900,
        fontSize: 21.0,
      ),

      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var x in firstList)
                Text(
                  x,
                  softWrap: true,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 203, 156, 12),
                    fontWeight: FontWeight.bold,
                    fontSize: 13.0,
                  ),
                ).pOnly(bottom: 8),
            ],
          ),
          10.widthBox,
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var x in secondList)
                Text(
                  x,
                  softWrap: true,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 203, 156, 12),
                    fontWeight: FontWeight.bold,
                    fontSize: 13.0,
                  ),
                ).pOnly(bottom: 8),
            ],
          ),
          10.widthBox,
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var x in thirdList)
                Text(
                  x,
                  softWrap: true,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.0,
                  ),
                ).pOnly(bottom: 8),
            ],
          ),
        ],
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ButtonStyle(
            fixedSize: WidgetStateProperty.all(Size(90, 40)),
            backgroundColor: WidgetStateProperty.all(
              const Color.fromARGB(255, 71, 13, 172),
            ),
          ),
          child: Text(
            "Cancel",
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.w800,
              fontSize: 18.0,
            ),
          ),
        ),
      ],
    );
  }
}
