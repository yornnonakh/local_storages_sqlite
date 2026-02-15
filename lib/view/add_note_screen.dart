import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:local_storage_sqlite/view/db_helper.dart';

class AddNoteScreen extends StatefulWidget {
  AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController position = TextEditingController();
  TextEditingController skill = TextEditingController();

  String selectedCat = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyActions: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(onPressed: () {}, child: Text('Cancel')),
            Text('Add Note'),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                position.clear();
                DbHelper.insertNote(
                  position.text,
                  skill.text,
                  selectedCat,
                  DateTime.now().toString(),
                );
                
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(15),
            width: double.infinity,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                // ignore: deprecated_member_use
                BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 5),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: position,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.title, size: 40),
                  hintText: 'Enter Position',
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.all(15),
            width: double.infinity,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                // ignore: deprecated_member_use
                BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 5),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: skill,
                maxLines: null,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.title, size: 40),
                  hintText: 'Enter Skill',
                ),
              ),
            ),
          ),
          Row(
            children: [
              Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Spacer(),
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedCat = "Personal";
                  });
                  log('Personal');
                },
                icon: (selectedCat == "Personal")
                    ? Icon(Icons.radio_button_checked)
                    : Icon(Icons.radio_button_off),
              ),
              Text('Personal'),
              SizedBox(width: 10),
              IconButton(
                onPressed: () {
                  setState(() {
                    selectedCat = "Work";
                  });
                  log('work');
                },
                icon: (selectedCat == "Work")
                    ? Icon(Icons.radio_button_checked)
                    : Icon(Icons.radio_button_off),
              ),
              Text('Work'),
            ],
          ),
        ],
      ),
    );
  }
}
