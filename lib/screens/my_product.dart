import 'package:flutter/material.dart';
import 'package:flutter_application_3/api.dart';
import 'package:flutter_application_3/model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  void initState() {
    super.initState();
    test_api.getALLProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Bài 4: Danh sách sản phẩm",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<List<Product>>(
        future: test_api.getALLProducts(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          return myGridView(snap.data!);
        },
      ),
    );
  }
}

// ---------------- GRID VIEW ------------------

Widget myGridView(List<Product> ls) {
  return GridView.builder(
    padding: EdgeInsets.all(12),
    itemCount: ls.length,
    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 250,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.58,
    ),
    itemBuilder: (context, index) {
      return myItemCard(ls[index], context);
    },
  );
}

// ---------------- ITEM CARD ------------------

Widget myItemCard(Product p, BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.pushNamed(
        context,
        '/detail',
        arguments: p,
      );
    },
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              p.image,
              height: 235,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 3),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.title,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Text(
                  "\$${p.price}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    SizedBox(width: 4),
                    Text(
                      "${p.rating.rate} (${p.rating.count})",
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  p.category,
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}