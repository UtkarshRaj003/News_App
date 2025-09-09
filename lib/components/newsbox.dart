import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:test_news_app/utils/colors.dart';
import 'package:test_news_app/utils/text.dart';

import 'fullview.dart';

class Newsbox extends StatelessWidget {
  final String imageurl, description, url, title, time;
  const Newsbox(
      {super.key,
      required this.imageurl,
      required this.description,
      required this.url,
      required this.title,
      required this.time,});

  @override
  Widget build(BuildContext context) {
    var w = MediaQuery.of(context).size.width;
    return Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Fullview(
                          imageurl: imageurl,
                          description: description,
                          url: url,
                          title: title,
                          time: time,
                        )));
          },
          child: Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.only(left: 5, right: 5, top: 5),
            width: w,
            color: AppColors.black,
            child: Row(
              children: [
                CachedNetworkImage(
                  imageUrl: imageurl,
                  imageBuilder: (context, imageProvider) => Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: imageProvider, fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.yellow),
                  ),
                  placeholder: (context, url) => CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                      modifiedText(
                          text: title, size: 16, color: AppColors.lightwhite),
                      modifiedText(
                          text: time, size: 16, color: AppColors.lightwhite),
                      // modifiedText(
                      //     text: description,
                      //     size: 12,
                      //     color: AppColors.lightwhite),
                    ]))
              ],
            ),
          ),
        ),
        DividerWidget()
      ],
    );
  }
}

class DividerWidget extends StatelessWidget {
  const DividerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20),
      child: Divider(
        color: AppColors.lightwhite,
      ),
    );
  }
}
