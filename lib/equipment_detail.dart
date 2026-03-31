import 'package:flutter/material.dart';

const String imageUrl = "http://localhost/final_66704466/php_api/images/";

class EquipmentDetail extends StatelessWidget {
  final dynamic item;

  const EquipmentDetail({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item['eq_name'])),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            //////////////////////////////////////////////////
            // 🖼 IMAGE
            //////////////////////////////////////////////////
            Center(
              child: Image.network(
                "$imageUrl${item['image']}",
                height: 200,
              ),
            ),

            const SizedBox(height: 20),

            //////////////////////////////////////////////////
            // 📦 NAME
            //////////////////////////////////////////////////
            Text(
              item['eq_name'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            //////////////////////////////////////////////////
            // 📝 DETAIL
            //////////////////////////////////////////////////
            Text(
              item['detail'],
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            //////////////////////////////////////////////////
            // 🔢 NUM
            //////////////////////////////////////////////////
            Text(
              "จำนวน: ${item['num']}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}