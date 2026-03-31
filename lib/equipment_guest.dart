import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'equipment_detail.dart';

const String baseUrl = "http://localhost/final_66704466/php_api/";
const String imageUrl = "http://localhost/final_66704466/php_api/images/";

class EquipmentGuest extends StatefulWidget {
  const EquipmentGuest({super.key});

  @override
  State<EquipmentGuest> createState() => _EquipmentGuestState();
}

class _EquipmentGuestState extends State<EquipmentGuest> {
  List equipment = [];
  List filtered = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchEquipment();
  }

  Future fetchEquipment() async {
    final response = await http.get(
      Uri.parse("${baseUrl}get_equipment.php"),
    );

    if (response.statusCode == 200) {
      setState(() {
        equipment = json.decode(response.body);
        filtered = equipment;
      });
    }
  }

  void search(String keyword) {
    final result = equipment.where((e) {
      return e['eq_name']
          .toString()
          .toLowerCase()
          .contains(keyword.toLowerCase());
    }).toList();

    setState(() {
      filtered = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ชื่ออุปกรณ์ (อุปกรณ์ทั้งหมด)")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              onChanged: search,
              decoration: const InputDecoration(
                hintText: "ค้นหาอุปกรณ์",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text("ไม่มีข้อมูล"))
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final e = filtered[index];

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          //////////////////////////////////////////////////
                          // ✅ คลิกดูรายละเอียดอุปกรณ
                          //////////////////////////////////////////////////
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    EquipmentDetail(item: e),
                              ),
                            );
                          },

                          leading: Image.network(
                            "$imageUrl${e['image']}",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),

                          title: Text(e['eq_name']),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e['detail']),
                              Text("จำนวน: ${e['num']}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}