import 'package:flutter/material.dart';
import 'package:flutter_learning/Color/constant.dart';

import '../components/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15.0),
          child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.translate(
                    offset: const Offset(-30, -30),
                    child: Image.asset("assets/logo.png",width: 200,),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -35),
                    child: Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 15, right: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: Colors.grey,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search...',
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 17,
                                ),
                                border: InputBorder.none,
                                isCollapsed: true,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(colorOrange),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              'Search',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -20),
                    child: Container(
                      width: 400,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset("assets/poster-02.jpg"),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text("New Arrivals",style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold
                      ),),
                      Spacer(),
                      IconButton(onPressed: (){}, icon: Icon(
                        Icons.shopping_bag_outlined,
                        size: 35,
                        color: Color(colorOrange),
                      ),),
                    ],
                  ),
                    GridView(
                      shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                          mainAxisExtent: 250

                        ),
                      children: [
                        Product(
                          name: "MacBook Pro M2",
                          price: "\$ 1000",
                          img: "assets/img_product_02-cutout.png",

                        ),Product(
                          name: "MacBook Pro M3",
                          price: "\$ 1999",
                          img: "assets/img_product_01-cutout.png",

                        ),Product(
                          name: "MacBook Pro M3",
                          price: "\$ 1999",
                          img: "assets/img_product_03.png",
                        ),Product(
                          name: "MacBook Pro M3",
                          price: "\$ 1999",
                          img: "assets/img_product_04.png",
                        ),
                      ],
                    ),
                ],
              ),
          ),
        ),
      ),
          bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(colorOrange),
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(label: "Home",icon: Icon(Icons.home)),
            BottomNavigationBarItem(label: "Shop",icon: Icon(Icons.shopping_bag_outlined)),
            BottomNavigationBarItem(label: "Favorite",icon: Icon(Icons.favorite_border)),
            BottomNavigationBarItem(label: "Me",icon: Icon(Icons.person_outline)),
          ],)
    );
  }
}

