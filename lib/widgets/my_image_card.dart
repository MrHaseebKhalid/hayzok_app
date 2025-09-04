import "dart:async";
import "package:flutter/material.dart";
import "package:hayzok_app/pages/detail_page.dart";
import "package:hayzok_app/utils/my_routes.dart";
import "package:velocity_x/velocity_x.dart";

class ImageCard extends StatelessWidget {
  final int index;
  final String imageName;
  final String imageTitle;
  const ImageCard({
    super.key,
    required this.imageName,
    required this.imageTitle,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      child: Material(
        color: const Color.fromARGB(255, 13, 4, 30),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          hoverDuration: Duration(milliseconds: 500),
          splashColor: const Color.fromARGB(255, 111, 46, 223),
          hoverColor: const Color.fromARGB(255, 59, 17, 133),
          borderRadius: BorderRadius.circular(12.0),
          onTap: () {
            Timer(Duration(milliseconds: 500), () {
              DetailPage.index = index;
              Navigator.pushNamed(context, MyRoutes.detailPageRoute);
            });
          },
          child: SizedBox(
            height: 190,
            width: 200,
            child: Card(
              shadowColor: const Color.fromARGB(255, 161, 111, 255),
              color: const Color.fromARGB(255, 21, 6, 47),
              elevation: 4.0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: BoxBorder.all(color: Colors.amber, width: 3.0),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9.0),
                      child: Image(
                        isAntiAlias: true,
                        image: AssetImage("assets/sketches/$imageName.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ).wh(130, 130),
                  5.heightBox,
                  Text(
                    imageTitle,
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.w800,
                      fontSize: 15.0,
                    ),
                  ),
                ],
              ).p2(),
            ),
          ),
        ),
      ),
    );
  }
}
