import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kino/const/app_colors.dart';
import 'package:kino/widget/my_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.image, required this.name});
  final String image;
  final String name;
  


  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 39),
        child: Column(
          children: [
            SizedBox(height: 60),
            Center(
              child: Container(
                height: 241,
                width: 181,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: AppColors.grey,
                ),
                child: Image.network(widget.image),
              ),
            ),
            SizedBox(height: 14),
            Text(
              widget.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 13),
            Row(
              children: [
                SizedBox(width: 60),
                Text(
                  '2022',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(width: 11),
                Text(
                  'United Kingdom',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(width: 11),
                Text(
                  'Horror',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.bel,
                  ),
                ),
                SizedBox(width: 11),
                Text(
                  'Fantasy',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.bel,
                  ),
                ),
              ],
            ),
            SizedBox(height: 13,),
Container(height: 38,width: 297,decoration: BoxDecoration(color: AppColors.grey, borderRadius: BorderRadius.circular(15)),child: Padding(
  padding: EdgeInsets.only(left: 30),
  child: Align(alignment: Alignment.topLeft, child: 
  Text('Add to watchlist')),
),),
            SizedBox(height: 20),

            Row(
              children: [
                SizedBox(width: 59),
                Text(
                  '7.9',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.amber,
                  ),
                ),
                SizedBox(width: 34,),
                 Text(
                  '546',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromARGB(255, 243, 242, 242),
                  ),
                ),
                SizedBox(width: 15,),
                 Text(
                  '7.9',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.amber,
                  ),
                ),
                SizedBox(width: 34,),
                 Text(
                  '546',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromARGB(255, 243, 242, 242),
                  ),
                ),

              ],
              
            ),
            SizedBox(height: 5,),
                        Row(
              children: [
                SizedBox(width: 59),
                Text(
                  '72839',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(width: 34,),
                 Text(
                  '1s. 10e. (45 m)',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.grey
                  ),
                ),
              ],
              
            ),
            SizedBox(height: 14,),
            Text('Upon escaping after decades of imprisonment by a mortal wizard,\nDream,the personification of dreams, sets about \nto reclaim his lost equipment  ', style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.bel
                  ),),
                  SizedBox(height: 22,),
                  Row(children: [Text('Videos' ,style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.bel
                  ),), SizedBox(width: 22,),Text('Photos', style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.bel
                  ),) ],),
                  SizedBox(height: 13,),
    //                SizedBox(
    //                 height: 130,
    //                 width: double.infinity,
    //                 child: ListView.builder(
    //                   scrollDirection: Axis.horizontal,
    //                   itemCount: 10,
    //                   itemBuilder:
    //  (context, index) =>MyWidget( name: snap.data?[itemIndex +30].primaryTitle ?? "no text",
    //                       url:
    //     snap.data?[itemIndex +30].primaryImage ??
    //        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucpvmQPFPFFQ2PomrKQh9zw7AV_OROfs6pg&s",
    //                    )
    //                 ),
    //               ),

          ],
        ),
      ),
    );
  }
}
