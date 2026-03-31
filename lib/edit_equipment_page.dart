import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

const String baseUrl =
    "http://localhost/final_66704466/php_api/";

class EditEquipmentPage extends StatefulWidget {
  final dynamic item;

  const EditEquipmentPage({super.key, required this.item});

  @override
  State<EditEquipmentPage> createState() => _EditEquipmentPageState();
}

class _EditEquipmentPageState extends State<EditEquipmentPage> {

  late TextEditingController nameController;
  late TextEditingController numController;
  late TextEditingController detailController;

  XFile? selectedImage;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.item['eq_name']);

    numController =
        TextEditingController(text: widget.item['num'].toString());

    detailController =
        TextEditingController(text: widget.item['detail']);
  }

  ////////////////////////////////////////////////////////////
  // PICK IMAGE
  ////////////////////////////////////////////////////////////

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectedImage = pickedFile;
      });
    }
  }

  ////////////////////////////////////////////////////////////
  // UPDATE
  ////////////////////////////////////////////////////////////

  Future<void> updateEquipment() async {

    var request = http.MultipartRequest(
      'POST',
      Uri.parse("${baseUrl}update_equipment_with_image.php"),
    );

    request.fields['id'] = widget.item['id'].toString();
    request.fields['eq_name'] = nameController.text;
    request.fields['num'] = numController.text;
    request.fields['detail'] = detailController.text;
    request.fields['old_image'] = widget.item['image'];

    if (selectedImage != null) {

      if (kIsWeb) {
        final bytes = await selectedImage!.readAsBytes();
        request.files.add(
          http.MultipartFile.fromBytes(
            'image',
            bytes,
            filename: selectedImage!.name,
          ),
        );
      } else {
        request.files.add(
          await http.MultipartFile.fromPath(
            'image',
            selectedImage!.path,
          ),
        );
      }
    }

    var response = await request.send();
    var responseData = await response.stream.bytesToString();

    final data = json.decode(responseData);

    if (data["success"] == true) {
      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("แก้ไขเรียบร้อย")),
      );
    }
  }

  ////////////////////////////////////////////////////////////
  // UI
  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    String imageUrl =
        "${baseUrl}images/${widget.item['image']}";

    return Scaffold(
      appBar: AppBar(title: const Text("แก้ไขอุปกรณ์")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: SingleChildScrollView(
          child: Column(
            children: [

              GestureDetector(
                onTap: pickImage,
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(),
                  ),
                  child: selectedImage == null
                      ? Image.network(imageUrl, fit: BoxFit.cover)
                      : kIsWeb
                          ? Image.network(selectedImage!.path)
                          : Image.file(File(selectedImage!.path)),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "ชื่ออุปกรณ์"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: numController,
                decoration: const InputDecoration(labelText: "จำนวน"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: detailController,
                decoration: const InputDecoration(labelText: "รายละเอียด"),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: updateEquipment,
                  child: const Text("บันทึก"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}