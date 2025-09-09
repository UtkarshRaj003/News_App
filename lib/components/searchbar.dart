import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test_news_app/utils/colors.dart';

import '../backends/function.dart';

class Searchfield extends StatefulWidget {
  const Searchfield({super.key});
  static TextEditingController searchcontroller =
      TextEditingController(text: '');

  @override
  State<Searchfield> createState() => _SearchfieldState();
}

class _SearchfieldState extends State<Searchfield> {
  @override
  void dispose() {
    Searchfield.searchcontroller.clear();
    // performSearch();
    super.dispose();
  }

  List searchResults = [];

  void performSearch() async {
    FocusScope.of(context).unfocus(); // Hide keyboard
    final query = Searchfield.searchcontroller.text.trim();

    if (query.isEmpty) return;

    try {
      final results = await fetchSearchNews(query);
      print('Results length: ${results.length}');
      setState(() {
        searchResults = results;
      });
    } catch (e) {
      print("Error fetching search results: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Container(
                height: 50,
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.only(left: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.black,
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                          child: TextField(
                        controller: Searchfield.searchcontroller,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          hintText: 'Search a Keyword or a Phrase',
                          hintStyle: GoogleFonts.lato(),
                          border: InputBorder.none,
                        ),
                      )),
                      InkWell(
                        onTap: () {
                          //Clear Search Field
                          setState(() {
                            Searchfield.searchcontroller.clear();
                          });

                          // performSearch();
                        },
                        child: Icon(
                          Icons.close,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      )
                    ],
                  ),
                ),
              )),
              InkWell(
                onTap: performSearch,
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.darkgrey,
                  ),
                  child: Icon(
                    Icons.search,
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              )
            ],
          ),
          Expanded(
            child: searchResults.isEmpty
                ? Center(child: Text('Search something...'))
                : ListView.builder(
                    itemCount: searchResults.length,
                    itemBuilder: (context, index) {
                      final news = searchResults[index];
                      return ListTile(
                        title: Text(news['title'] ?? 'No title'),
                        subtitle: Text(news['description'] ?? 'No description'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
