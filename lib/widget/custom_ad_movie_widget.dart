import 'package:flutter/material.dart';
import 'package:kino/const/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class CustomAdMovieWidget extends StatelessWidget {
  const CustomAdMovieWidget({super.key, required this.url, required this.name,
   required this.reyting});
  final String url;
  final String name;
  final String reyting;
  
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            url,

            fit: BoxFit.cover,
            width: double.infinity,

            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress != null) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.white,

                  child: Container(
                    height: MediaQuery.sizeOf(context).height * 0.15,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                );
              } else {
                return child;
              }
            },
          ),
          Positioned(top: 90, child: Text(name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,  color:AppColors.bel ),)),
     Positioned(top: 120, child: Text(reyting, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.bel),)),
         ],
      ),
    );
  }
}
