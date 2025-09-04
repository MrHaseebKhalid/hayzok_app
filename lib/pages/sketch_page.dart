import "package:flutter/material.dart";
import "package:hayzok_app/backend/my_info.dart";
import "package:hayzok_app/utils/my_routes.dart";
import "package:hayzok_app/widgets/my_image_card.dart";
import "package:velocity_x/velocity_x.dart";
import "dart:async";

class SketchPage extends StatelessWidget {
  const SketchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          onTap: (value) {
            if (value == 0) {
              Timer(Duration(milliseconds: 500), () {
                Navigator.pushNamed(context, MyRoutes.mainPageRoute);
              });
            } else if (value == 1) {
              Timer(Duration(milliseconds: 500), () {
                Navigator.pushNamed(context, MyRoutes.infoPageRoute);
              });
            }
          },
          currentIndex: 2,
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
        backgroundColor: const Color.fromARGB(255, 13, 4, 30),
        body: Center(
          child: Column(
            children: [
              35.heightBox,
              Text(
                "Sketches",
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
                  fontSize: 50,
                ),
              ),

              30.heightBox,
              Container(
                padding: EdgeInsets.only(
                  left: 10.0,
                  right: 10.0,
                  top: 10.0,
                  bottom: 10.0,
                ),
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    color: const Color.fromARGB(255, 126, 70, 222),
                    width: 5.0,
                  ),
                  borderRadius: BorderRadius.circular(25.0),
                ),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 160 / 195,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                  ),
                  itemCount: MyInfo.imagesInfoList.length,
                  itemBuilder: (context, index) => ImageCard(
                    index: index,
                    imageName: MyInfo.imagesInfoList[index]["imageName"]!,
                    imageTitle: MyInfo.imagesInfoList[index]["imageTitle"]!,
                  ),
                ),
              ).wh(400, 540),
            ],
          ),
        ).pOnly(left: 16.0, right: 16.0),
      ),
    );
  }
}
