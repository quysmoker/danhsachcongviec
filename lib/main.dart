import 'package:flutter/material.dart';
import 'package:todolist/modal/items.dart';

import 'widget/card_body_widget.dart';
import 'widget/cart_modal_bottom.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: Colors.cyanAccent),
      home: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<DataItems> items = [];

  void _handleAddTask(String name) {
    final newItem = DataItems(id: DateTime.now().toString(), name: name);
    setState(() {
      items.add(newItem);
    });
  }

  void _handleDeleteTask(String id) {
    // rebuil lại  khi xóa cong viec
    setState(() {
      items.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "DANH SÁCH CÔNG VIỆC",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Color(0xFF0175C2),
      ),
      // -----------------------danh sách công việc-----------------------
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: items
              .map(
                (item) => CardBody(
                  index: items.indexOf(item),
                  item: item,
                  handleDelete: _handleDeleteTask,
                ),
              )
              .toList(),
        ),
      ),
      //-----------------------------thêm công việc-----------------------
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return ModalBottom(addTask: _handleAddTask);
            },
          );
        },
        child: const Icon(Icons.add, size: 40),
      ),
    );
  }
}
