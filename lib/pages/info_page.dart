import "dart:async";
import "package:flutter/material.dart";
import "package:hayzok_app/utils/my_routes.dart";
import "package:hayzok_app/widgets/my_card.dart";
import "package:velocity_x/velocity_x.dart";

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: BottomNavigationBar(
            onTap: (value) {
              if (value == 0) {
                Timer(Duration(milliseconds: 500), () {
                  Navigator.pushNamed(context, MyRoutes.mainPageRoute);
                });
              } else if (value == 2) {
                Timer(Duration(milliseconds: 500), () {
                  Navigator.pushNamed(context, MyRoutes.sketchPageRoute);
                });
              }
            },
            currentIndex: 1,
            iconSize: 10.0,
            backgroundColor: const Color.fromARGB(255, 33, 10, 75),
            items: [
              BottomNavigationBarItem(
                icon: Image.asset("assets/icons/home_icon.png").wh(40, 40),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Image.asset("assets/icons/profile_icon.png").wh(40, 40),
                label: "Profile",
              ),
              BottomNavigationBarItem(
                icon: Image.asset("assets/icons/sketches_icon.png").wh(40, 40),
                label: "Sketches",
              ),
            ],
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 13, 4, 30),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                35.heightBox,
                Text(
                  "Profile",
                  style: TextStyle(
                    shadows: [
                      Shadow(
                        color: const Color.fromARGB(255, 99, 42, 255),
                        blurRadius: 7.0,
                      ),
                      Shadow(
                        color: const Color.fromARGB(255, 129, 84, 253),
                        blurRadius: 7.0,
                      ),
                      Shadow(
                        color: const Color.fromARGB(255, 184, 77, 255),
                        blurRadius: 15.0,
                      ),
                    ],
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 203, 156, 12),
                    fontSize: 60,
                  ),
                ),

                30.heightBox,
                Container(
                  padding: EdgeInsets.only(left: 7.0, right: 7.0, top: 15.0),
                  decoration: BoxDecoration(
                    border: BoxBorder.all(
                      color: const Color.fromARGB(255, 126, 70, 222),
                      width: 5.0,
                    ),

                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    children: [
                      MyCard(headingText: "Personal Info 1.0", cardIndex: 0),
                      MyCard(headingText: "Personal Info 2.0", cardIndex: 1),
                      MyCard(headingText: "House Info", cardIndex: 2),
                      MyCard(headingText: "Education", cardIndex: 3),
                      MyCard(headingText: "Hobbies", cardIndex: 4),
                      MyCard(headingText: "Participations", cardIndex: 5),
                      MyCard(headingText: "Favourite 1.0", cardIndex: 6),
                      MyCard(headingText: "Favourite 2.0", cardIndex: 7),
                    ],
                  ),
                ).wh(450, 635),
                20.heightBox,
              ],
            ),
          ).pOnly(left: 10.0, right: 10.0),
        ).pOnly(left: 10.0, right: 10.0),
      ),
    );
  }
}
