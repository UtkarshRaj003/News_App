import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_news_app/backends/function.dart';
import 'package:test_news_app/components/appbar.dart';
import 'package:test_news_app/pages/common_page.dart';

import '../components/searchbar.dart';


class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> menu = [
      'Technology',
      'Entertainment',
      'Business',
      'General',
      'Health',
      'Sports',
      'Science'
    ];

    List<String> menuImages = [
      'assets/images/technology.jpg', // Image for Technology
      'assets/images/entertainment.jpg', // Image for Entertainment
      'assets/images/business.jpg', // Image for Business
      'assets/images/general.jpg', // Image for General
      'assets/images/health.jpg', // Image for Health
      'assets/images/sports.jpg', // Image for Sports
      'assets/images/science.jpg' // Image for Science
    ];
    return Scaffold(
      appBar: appbar(),
      body: Column(
        children: [
          Searchbar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10),
                  itemCount: menu.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      child: Container(
                          height: 100,
                          width: 100,
                          color: Colors.grey.withAlpha(100),
                          child: Stack(
                            children: [
                              Opacity(
                                opacity: 0.6,
                                child: Image.asset(
                                  menuImages[index],
                                  height: 135, // Set the height of the image
                                  width: 135, // Set the width of the image
                                  fit: BoxFit
                                      .cover, // To make sure image fits within the space
                                ),
                              ),
                              Positioned(
                                bottom: 5,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(menu[index],
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFamily: GoogleFonts.lato().fontFamily)),
                                ),
                              ),
                            ],
                          )),
                      onTap: () {
                        switch (menu[index]) {
                          case 'Technology':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchtechnews(), name: 'Technology',)));
                            break;
                          case 'Entertainment':
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => common(data: fetchentertainmentnews(), name: 'Entertainment',)));
                            break;
                          case 'Business':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchbusinessnews(), name: 'Business',)));
                            break;
                          case 'General':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchgeneralnews(), name: 'General',)));
                            break;
                          case 'Health':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchhealthnews(), name: 'Health',)));
                            break;
                          case 'Sports':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchsportsnews(), name: 'Sports',)));
                            break;
                          case 'Science':
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => common(data: fetchsciencenews(), name: 'Science',)));
                            break;
                        }
                      },
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }
}




class Searchbar extends StatelessWidget {
  const Searchbar({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => Searchfield()));
      },
      child: Container(
          margin: EdgeInsets.only(left: 15, right: 15, top: 12, bottom: 12),
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.grey.withAlpha(300),
              borderRadius: BorderRadius.circular(25)),
          padding: EdgeInsets.only(left: 25, right: 25, bottom: 10, top: 14),
          child: Text("Search any news here...",style: TextStyle(fontSize: 18),)),
    );
  }
}