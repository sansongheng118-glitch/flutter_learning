import 'package:flutter/material.dart';


class Product extends StatelessWidget {
  final String name;
  final String price;
  final String img;

  const new({
    super.key,
    required this.name,
    required this.price,
    required this.img,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Image.asset(img),
        ),
        SizedBox(
          height: 10,
        ),
        Text(name,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        Text(price,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
      ],
    );
  }
}