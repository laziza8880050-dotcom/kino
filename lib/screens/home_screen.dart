import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kino/const/app_colors.dart';
import 'package:kino/service/api_service.dart';
import 'package:kino/widget/custom_ad_movie_widget.dart';
import 'package:kino/widget/my_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder(
        future: ApiService.getTopMovies(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(
              child: Text(
                'LOADING..',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
            );
          } else if (snap.hasData) {
            return SafeArea(
              child: Column(
                children: [
                  SizedBox(height: 30),
                  SizedBox(
                    height: 151,
                    child: CarouselSlider.builder(
                      options: CarouselOptions(
                        scrollDirection: Axis.horizontal,
                        height: 151,
                      ),
                      itemCount: 10,
                      itemBuilder:
                          (
                            BuildContext context,
                            int index,
                            int pageViewIndex,
                          ) => CustomAdMovieWidget(
                            reyting: snap.data?[index].type ?? "no rayting",
                            name:
                                snap.data?[index].primaryTitle ?? "no text",
                            url:
                                snap.data?[index].primaryImage ??
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucpvmQPFPFFQ2PomrKQh9zw7AV_OROfs6pg&s",
                          ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 29),
                    child: Column(
                      children: [
                        Align(
                          alignment: AlignmentGeometry.topLeft,
                          child: Text(
                            'Featured today',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 2),
                        Align(
                          alignment: AlignmentGeometry.topLeft,
                          child: Text(
                            'New and Upcoming Prequels, Sequels, and Spin-Offs',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grey,
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        SizedBox(
                          height: 130,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 10,
                            itemBuilder: (context, index) => MyWidget(
                          
                              name:
                                  snap.data?[index + 10].primaryTitle ??
                                  "no text",
                              url:
                                  snap.data?[index + 10].primaryImage ??
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucpvmQPFPFFQ2PomrKQh9zw7AV_OROfs6pg&s",
                            ),
                          ),
                        ),

                        SizedBox(height: 15),
                        Align(
                          alignment: AlignmentGeometry.topLeft,
                          child: Text(
                            'Has Your Favorite Show Been Renewed or Canceled?',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grey,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 130,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 10,
                            itemBuilder: (context, index) => MyWidget(
                              name:
                                  snap.data?[index + 20].primaryTitle ??
                                  "no text",
                              url:
                                  snap.data?[index + 20].primaryImage ??
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucpvmQPFPFFQ2PomrKQh9zw7AV_OROfs6pg&s",
                            ),
                          ),
                        ),
                        SizedBox(height: 35),
                        Align(
                          alignment: AlignmentGeometry.topLeft,
                          child: Text(
                            'What to watch',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 2),
                        Align(
                          alignment: AlignmentGeometry.topLeft,
                          child: Text(
                            'New and Upcoming Prequels, Sequels, and Spin-Offs',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grey,
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        SizedBox(
                          height: 130,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 10,
                            itemBuilder: (context, index) => MyWidget(
                              name:
                                  snap.data?[index + 30].primaryTitle ??
                                  "no text",
                              url:
                                  snap.data?[index + 30].primaryImage ??
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucpvmQPFPFFQ2PomrKQh9zw7AV_OROfs6pg&s",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          } else if (snap.hasError) {
            return Center(
              child: TextButton(
                onPressed: () {
                  setState(() {});
                },
                child: Text(snap.error.toString()),
              ),
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
