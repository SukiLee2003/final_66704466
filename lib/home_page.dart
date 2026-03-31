import 'package:flutter/material.dart';

// import หน้าอื่น
// import 'equipment_list.dart';      // Admin (CRUD)
import 'equipment_guest.dart';     // Guest (view only)
import 'login_admin.dart';

// สร้างหน้า HomePage (หน้าแรก)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 สีพื้นหลัง
      backgroundColor: const Color.fromARGB(255, 191, 130, 231),

      // 🔹 AppBar
      appBar: AppBar(
        title: const Text('หน้าแรก'),
        backgroundColor: const Color.fromARGB(255, 155, 43, 189),
        foregroundColor: Colors.white,
      ),

      // 🔹 Drawer เมนู
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 252, 217, 165),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // 🔸 Header
            const UserAccountsDrawerHeader(
              accountName: Text('Suki Lee Xin Yao'),
              accountEmail: Text('66704466'),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person),
              ),
            ),

            //////////////////////////////////////////////////
            // 🔸 หน้าแรก (Guest)
            //////////////////////////////////////////////////
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('หน้าแรก'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            //////////////////////////////////////////////////
            // 🔸 เข้าสู่ระบบ (Admin Login)
            //////////////////////////////////////////////////
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('เข้าสู่ระบบ'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginAdmin()),
                );
              },
            ),

            //////////////////////////////////////////////////
            // 🔸 อุปกรณ์ (Guest view ❗สำคัญ)
            //////////////////////////////////////////////////
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('อุปกรณ์'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EquipmentGuest(), 
                  ),
                );
              },
            ),
          ],
        ),
      ),

      ////////////////////////////////////////////////////////////
      // 🔥 หน้าแรก = Guest view (ไม่มี CRUD)
      ////////////////////////////////////////////////////////////
      body: const EquipmentGuest(),
    );
  }
}