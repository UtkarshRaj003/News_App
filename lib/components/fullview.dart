import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_news_app/utils/text.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/colors.dart';

class Fullview extends StatefulWidget {
  const Fullview(
      {super.key,
      required this.imageurl,
      required this.description,
      required this.url,
      required this.title,
      required this.time,
      });
  final String imageurl, description, url, title, time;

  @override
  State<Fullview> createState() => _FullviewState();
}

_launchURL(var url) async {
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}

class _FullviewState extends State<Fullview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 400,
            child: Stack(children: [
              Container(
                  foregroundDecoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black, Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  // width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20)),
                      image: DecorationImage(
                          image: NetworkImage(widget.imageurl),
                          fit: BoxFit.cover))),
              Positioned(
                bottom: 10,
                child: Container(
                  width: 350,
                  padding: EdgeInsets.all(10),
                  child: modifiedText(
                      text: widget.title, size: 20, color: Colors.white),
                ),
              ),
            ]),
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: modifiedText(
                text: widget.time, size: 16, color: AppColors.lightwhite),
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: modifiedText(
                text: widget.description, size: 16, color: Colors.white),
          ),Container(
            padding: EdgeInsets.all(10),
            child: modifiedText(
                text: widget.description, size: 16, color: Colors.white),
          ),
          InkWell(
            onTap: () {
              _launchURL(widget.url);
            },
            child: Container(
                padding: EdgeInsets.all(10),
                child: Text(
                  'Read Full Article',
                  style: TextStyle(color: Colors.blue),
                )),
          )
        ]));
  }
}

// RichText(
// text: TextSpan(
// children: <TextSpan>[
// TextSpan(
// text: 'Read Full Article',
// recognizer: TapGestureRecognizer()
// ..onTap = () {
// _launchURL(widget.url);
// },
// style: GoogleFonts.lato(
// color: Colors.blue.shade400,
// )),
// ],
// ),
// ),
