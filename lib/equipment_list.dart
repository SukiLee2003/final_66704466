import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'add_equipment_page.dart';
import 'edit_equipment_page.dart';
import 'home_page.dart';
import 'equipment_detail.dart';

const String baseUrl = "http://localhost/final_66704466/php_api/";
const String imageUrl = "http://localhost/final_66704466/php_api/images/";

class EquipmentList extends StatefulWidget {
  final String name;

  const EquipmentList({super.key, required this.name});

  @override
  State<EquipmentList> createState() => _EquipmentListState();
}

class _EquipmentListState extends State<EquipmentList> {
  List equipment = [];
  List filtered = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchEquipment();
  }

  ////////////////////////////////////////////////////////////
  // FETCH
  ////////////////////////////////////////////////////////////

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

  ////////////////////////////////////////////////////////////
  // SEARCH
  ////////////////////////////////////////////////////////////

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

  ////////////////////////////////////////////////////////////
  // DELETE
  ////////////////////////////////////////////////////////////

  Future deleteEquipment(int id) async {
    await http.get(
      Uri.parse("${baseUrl}delete_equipment.php?id=$id"),
    );

    fetchEquipment();
  }

  ////////////////////////////////////////////////////////////
  // CONFIRM DELETE
  ////////////////////////////////////////////////////////////

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("ยืนยันการลบ"),
        content: const Text("ต้องการลบข้อมูลนี้หรือไม่"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ยกเลิก"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              deleteEquipment(id);
            },
            child: const Text("ลบ"),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  // UI
  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //////////////////////////////////////////////////
      // 🔥 AppBar（Welcome + Logout）
      //////////////////////////////////////////////////
      appBar: AppBar(
        title: const Text("Equipment List"),
        actions: [
          Center(
            child: Text(
              "Welcome, ${widget.name}",
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      //////////////////////////////////////////////////
      // ➕ ADD BUTTON
      //////////////////////////////////////////////////
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEquipmentPage(),
            ),
          );

          if (result == true) {
            fetchEquipment();
          }
        },
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          //////////////////////////////////////////////////
          // SEARCH
          //////////////////////////////////////////////////
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              onChanged: search,
              decoration: const InputDecoration(
                hintText: "Search equipment",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          //////////////////////////////////////////////////
          // LIST
          //////////////////////////////////////////////////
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
                          
                          onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EquipmentDetail(item: e),
      ),
    );
  },                                               
                          
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              "$imageUrl${e['image']}",
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),

                          title: Text(e['eq_name'] ?? ""),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e['detail'] ?? ""),
                              Text("จำนวน: ${e['num']}"),
                            ],
                          ),

                          isThreeLine: true,

                          //////////////////////////////////////////////////
                          // ⋮ MENU
                          //////////////////////////////////////////////////
                          trailing: PopupMenuButton(
                            onSelected: (value) async {
                              if (value == "edit") {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditEquipmentPage(item: e),
                                  ),
                                );

                                if (result == true) {
                                  fetchEquipment();
                                }

                              } else if (value == "delete") {
                                confirmDelete(e['id']);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "edit",
                                child: Text("แก้ไข"),
                              ),
                              const PopupMenuItem(
                                value: "delete",
                                child: Text("ลบ"),
                              ),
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