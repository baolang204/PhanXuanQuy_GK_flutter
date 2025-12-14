import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Bài 2: Place Layout',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            block1(),
            const SizedBox(height: 20),
            block2(),
            const SizedBox(height: 20),
            block3(),
            const SizedBox(height: 20),
            block4(),
          ],
        ),
      ),
    );
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1758771816404-d4de53a775fc?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }

  Widget block2() {
    var title = "Oeschinen Lake Campground";
    var subtitle = "Kandersteg, Switchland";
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 20),
              ),
              const SizedBox(height: 13),
              Text(subtitle),
            ],
          ),
          Row(
            children: [
              Icon(
                Icons.star,
                color: Colors.red,
              ),
              Text("41"),
            ],
          )
        ],
      ),
    );
  }

  Widget block3() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: [
            Icon(
              Icons.phone,
              color: Colors.lightBlue,
            ),
            const SizedBox(height: 10),
            Text(
              "CALL",
              style: TextStyle(color: Colors.lightBlueAccent),
            )
          ],
        ),
        Column(
          children: [
            Icon(
              Icons.send,
              color: Colors.lightBlue,
            ),
            const SizedBox(height: 10),
            Text(
              "TURN",
              style: TextStyle(color: Colors.lightBlueAccent),
            )
          ],
        ),
        Column(
          children: [
            Icon(
              Icons.share,
              color: Colors.lightBlue,
            ),
            const SizedBox(height: 10),
            Text(
              "SHARE",
              style: TextStyle(color: Colors.lightBlueAccent),
            )
          ],
        ),
      ],
    );
  }

  Widget block4() {
    var data =
        "In recent decades, technology has become an inseparable part of modern education. From interactive whiteboards to online learning platforms, digital tools are transforming the way students access knowledge and teachers deliver lessons. Education is no longer limited to classrooms, textbooks, and face-to-face lectures. Instead, it has expanded into a global and dynamic environment where learning can take place anytime and anywhere.";
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Text(data),
    );
  }
}