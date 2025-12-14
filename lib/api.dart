import 'package:dio/dio.dart';
import 'package:flutter_application_3/model/product.dart';

class API {
  Future<List<Product>> getALLProducts() async {
    var url = 'https://fakestoreapi.com/products';
    Dio dio = Dio();
    var response = await dio.request(url);
    List<Product> ls = [];
    if (response.statusCode == 200) {
      List data = response.data;
      ls = data.map((json) => Product.fromJson(json)).toList();
    } else {
      print("Loi ket noi API");
    }
    return ls;
  }
}

var test_api = API();