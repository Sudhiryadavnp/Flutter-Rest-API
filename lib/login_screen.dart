import 'package:dio/dio.dart';
import 'package:ecard/models/user_info.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
late  Dio dio = Dio();
  String baseUrl= "https://fakestoreapi.com";

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
      ),
      body: Column(
        spacing: 10,
        children: [
          TextFormField(
            // keyboardType: TextInputType.number,
            controller: usernameController,
            onSaved: (newValue) {},
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12)
              )
            ),
          ),
          
          

          TextFormField(
            // keyboardType: TextInputType.text,
            controller: passwordController,
            onSaved: (newValue) {},
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12)
              )
            ),
          ),

         isLoading ?CircularProgressIndicator() : ElevatedButton(onPressed: () {

            var username = usernameController.text.trim();
            var password = passwordController.text.trim();

            print("my data is $username and $password");

            authLogin(username, password);
          }, child: Text("Login")),

          ElevatedButton(onPressed: () {
            updateProduct();
          }, child: Text("Update")),
          ElevatedButton(onPressed: () {
            deleteProduct(1);
          }, child: Text("Delete"))
        ],
      ),
    );
  }

  Future authLogin(String username, String password) async{
   
      var userInfo = UserInfo(username: username, password: password).toMap();
      

    try{
      setState(() {
        isLoading = true;
      });
      final response = await dio.post(
       "https://fakestoreapi/auth/login",
      data: userInfo,
    options: Options(headers: {"Content-Type": "application/json"}),
    );
     print('Response ${response.statusCode}');
    } 
    
    catch(e){
      if(kDebugMode){
        print("Error is ${e.toString()}");
      }
      
    } 
    
    finally{
      setState(() {
        isLoading =false;
      });
    }
  }

  Future updateProduct() async{
    final response =await dio.put('$baseUrl/products/1', data: {
      {
      "id": 0,
      "title": "This is fake product",
      "price": 0.1,
      "description": "This is a test product",
      "category": "Test Category",
      "image": "http://example.com"
    }
    });
    print('Updated ${response.statusCode}');
  }
  
  Future deleteProduct(int id )async{
    final response = await dio.delete('$baseUrl/products/$id');
    if(response.statusCode==200){
        print("Deleted Product");
    }
  }
}