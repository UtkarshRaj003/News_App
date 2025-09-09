import 'package:flutter/material.dart';
import 'package:test_news_app/components/newsbox.dart';
import 'package:test_news_app/utils/constants.dart';
import '../utils/colors.dart';



class common extends StatefulWidget {
  const common({
    super.key,
    required this.data,
    required this.name,
  });
  final Future<List> data;
  final String name;

  @override
  State<common> createState() => _commonState();
}

class _commonState extends State<common> {
  late Future<List> news;

  @override
  void initState() {
    super.initState();
    news = widget.data;
  }

  @override
  Widget build(BuildContext context) {
    var w = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          title: Text(widget.name),
        ),
        body: Expanded(
          child: Container(
              width: w,
              child: FutureBuilder<List>(
                future: widget.data,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          return Newsbox(
                            imageurl:
                                snapshot.data![index]['urlToImage'] != null
                                    ? snapshot.data![index]['urlToImage']
                                    : Constants.imageurl,
                            description: snapshot.data![index]
                                    ['description']
                                .toString(),
                            url: snapshot.data![index]['url'],
                            title: snapshot.data![index]['title'],
                            time: snapshot.data![index]['publishedAt'],
                          );
                        });
                  } else if (snapshot.hasError) {
                    return Text(snapshot.error.toString());
                  }
                  return Center(
                      child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ));
                },
              )),
        ));
  }
}
