import 'package:flutter/material.dart';

class CourseListScreen extends StatelessWidget {
  const CourseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Bài 5: Danh sách khóa học',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return ListView(
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index) => item()),
    );
  }

  Widget item() {
    return Container(
      height: 150,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(top: 0, bottom: 10, left: 10, right: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: NetworkImage(
              "https://png.pngtree.com/thumb_back/fh260/back_pic/04/24/66/495836a65fcb8f9.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "XML và ứng dụng - Nhóm 1",
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    "2025-20261.1.TIN1111.1",
                    style: TextStyle(color: Colors.white),
                  )
                ],
              ),
              Text(
                "50 học viên",
                style: TextStyle(color: Colors.white),
              )
            ],
          ),
          IconButton(
            onPressed: () {
              print("Menu clicked");
            },
            icon: Icon(Icons.more_horiz, color: Colors.white),
          )
        ],
      ),
    );
  }
}