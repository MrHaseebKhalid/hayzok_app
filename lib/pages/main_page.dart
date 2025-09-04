import "dart:async";
import "package:flutter/material.dart";
import "package:hayzok_app/utils/my_routes.dart";
import "package:velocity_x/velocity_x.dart";

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: BottomNavigationBar(
            onTap: (value) {
              if (value == 1) {
                Timer(Duration(milliseconds: 500), () {
                  Navigator.pushNamed(context, MyRoutes.infoPageRoute);
                });
              } else if (value == 2) {
                Timer(Duration(milliseconds: 500), () {
                  Navigator.pushNamed(context, MyRoutes.sketchPageRoute);
                });
              }
            },
            currentIndex: 0,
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
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              50.heightBox,
              Text(
                "Hayzok",
                style: TextStyle(
                  shadows: [
                    Shadow(
                      color: const Color.fromARGB(255, 99, 42, 255),
                      blurRadius: 10.0,
                    ),
                    Shadow(
                      color: const Color.fromARGB(255, 129, 84, 253),
                      blurRadius: 10.0,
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

              10.heightBox,

              Text(
                "Portfolio App",
                style: TextStyle(
                  shadows: [
                    Shadow(
                      color: const Color.fromARGB(255, 184, 77, 255),
                      blurRadius: 6.0,
                    ),
                  ],
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 173, 135, 22),
                  fontSize: 20,
                ),
              ),

              30.heightBox,

              CircleAvatar(
                radius: 77,
                backgroundColor: const Color.fromARGB(255, 131, 86, 252),
                child: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 173, 135, 22),
                  radius: 74,
                  child: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 23, 11, 81),
                    radius: 70,
                    foregroundImage: AssetImage("assets/images/profile.jpg"),
                    child: Text(
                      "H",
                      style: TextStyle(
                        shadows: [
                          Shadow(
                            color: const Color.fromARGB(255, 121, 75, 247),
                            blurRadius: 6.0,
                          ),
                        ],
                        fontSize: 60.0,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 173, 135, 22),
                      ),
                    ),
                  ),
                ),
              ),
              70.heightBox,
              Container(
                padding: EdgeInsets.only(top: 17.0, left: 10.0),
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    width: 5.0,
                    color: const Color.fromARGB(255, 140, 77, 249),
                  ),
                  color: const Color.fromARGB(255, 26, 8, 58),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Icon(
                          Icons.person,
                          color: const Color.fromARGB(255, 173, 135, 22),
                        ),
                        19.heightBox,
                        ImageIcon(
                          AssetImage("assets/icons/status_icon.png"),
                          color: const Color.fromARGB(255, 173, 135, 22),
                        ),
                        19.heightBox,
                        Icon(
                          Icons.email,
                          color: const Color.fromARGB(255, 173, 135, 22),
                        ),
                        19.heightBox,
                        Icon(
                          Icons.phone,
                          color: const Color.fromARGB(255, 173, 135, 22),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        2.heightBox,
                        Text(
                          "Name",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        21.heightBox,
                        Text(
                          "Status",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        22.heightBox,
                        Text(
                          "Email",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        19.heightBox,
                        Text(
                          "Contact",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                      ],
                    ).pOnly(left: 10.0),
                    Column(
                      children: [
                        2.heightBox,
                        Text(
                          ":",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        20.heightBox,
                        Text(
                          ":",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        21.heightBox,
                        Text(
                          ":",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        20.heightBox,
                        Text(
                          ":",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 203, 156, 12),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                      ],
                    ).pOnly(left: 10.0),
                    Column(
                      children: [
                        2.heightBox,
                        Text(
                          "*******",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        20.heightBox,
                        Text(
                          "Student",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        21.heightBox,
                        Text(
                          "abc******@gmail.com",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                        22.heightBox,
                        Text(
                          "+92-3********5",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                          ),
                        ),
                      ],
                    ).pOnly(left: 13.0),
                  ],
                ),
              ).wh(400, 200),
            ],
          ).p16(),
        ),
      ),
    );
  }
}
