import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home_screen';
  List category = [];
  Future<dynamic> getData()async{
    Dio dio = Dio();
    var response = await dio.get("https://rickandmortyapi.com/api/character");
    var data = response.data["results"];
    category = data;
    return category;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          toolbarHeight: 80,
          centerTitle: true,
          title: const Text(
            'Images',
            style: TextStyle(
                color: Colors.white, fontSize: 25, fontWeight: FontWeight.w500),
          ),
        ),
        body: FutureBuilder(
            future: getData(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: (
                      GridView.builder(
                          itemCount: category.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            // crossAxisSpacing: 1,
                              crossAxisCount: 2), itemBuilder:  (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: (
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(15),

                                        child: Image.network(
                                          category[index]["image"],
                                          width: double.infinity,
                                          height: 100,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      SizedBox(height: 8,),
                                      Text(
                                        category[index]["name"],
                                        style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.teal),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,

                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Text(
                                              category[index]["species"],
                                              style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.teal),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,

                                            ),
                                            SizedBox(width: 22),
                                            VerticalDivider(
                                              color: Colors.black,
                                              thickness: 0.8,
                                              width: 25,
                                              indent: 7,
                                              endIndent: 7,
                                            ),
                                            SizedBox(width: 18),

                                            Text(
                                              category[index]["gender"],
                                              style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.teal),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,

                                            ),
                                          ],
                                        ),
                                      )

                                    ],
                                  )

                              ),
                            ),
                          ),
                        );
                      }
                      )
                  ),
                );

              }if(snapshot.connectionState == ConnectionState.waiting){
                return Center(child: CircularProgressIndicator(
                  color: Colors.teal,
                ));

              }if(snapshot.hasError){
                return Center(child: (Text(snapshot.error.toString())));
              }
              return Container();
            }



        )

    );
  }
  }

