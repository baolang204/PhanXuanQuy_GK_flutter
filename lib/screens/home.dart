import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Bài 3: Search & Grid',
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
    return SingleChildScrollView(
      child: item(),
    );
  }

  Widget item() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.notifications, size: 35),
              Icon(Icons.extension, size: 35)
            ],
          ),
          SizedBox(height: 20),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: 'Welcome,\n',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: 'Charlie',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: Icon(Icons.search, color: Colors.blue),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 2),
              ),
            ),
          ),
          SizedBox(height: 35),
          Text(
            "Saved Places",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              Image.asset('assets/images/cai-thao.jpg', fit: BoxFit.cover),
              Image.asset('assets/images/ca-phe-arabica.jpg',
                  fit: BoxFit.cover),
              Image.asset('assets/images/sau-rieng.jpg', fit: BoxFit.cover),
              Image.asset('assets/images/xoai-hl.png', fit: BoxFit.cover),
            ],
          ),
        ],
      ),
    );
  }
}