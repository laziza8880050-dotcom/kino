import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kino/const/app_colors.dart';
import 'package:kino/screens/detail_screen.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key, required this.name, required this.url, });
  final String url;
  final String name;
  

  @override
  Widget build(BuildContext context) {
    print("URL keldi $url");
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(image: url, name: name,)));
      },
      child: Container(
        height: 118,
        width: 80,
        margin: EdgeInsets.only(right: 20),

        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.network(
                url,

                fit: BoxFit.contain,
                width: MediaQuery.sizeOf(context).width,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return CupertinoActivityIndicator(color: AppColors.grey);
                  } else {
                    return child;
                  }
                },
              ),
            ),
            Text(name, style: TextStyle(fontSize: 12, color: AppColors.bel)),
          ],
        ),
      ),
    );
  }
}
