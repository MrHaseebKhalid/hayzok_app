import "package:flutter/material.dart";
import "package:hayzok_app/backend/my_info.dart";
import "package:velocity_x/velocity_x.dart";

class DetailPage extends StatelessWidget {
  static int? index;
  const DetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 13, 4, 30),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Text(
            MyInfo.imagesInfoList[index!]["imageTitle"]!,
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.w800,
              fontSize: 30.0,
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
            color: Colors.white,
          ),
        ),
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              border: BoxBorder.all(color: Colors.amber, width: 4.0),
              borderRadius: BorderRadius.circular(16.0),
              color: Colors.transparent,
              image: DecorationImage(
                image: AssetImage(
                  "assets/sketches/${MyInfo.imagesInfoList[index!]["imageName"]}.jpg",
                ),
                alignment: Alignment.center,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ).wh(380, 400).p16(),
        ),
      ),
    );
  }
}
