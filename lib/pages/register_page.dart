import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'todo_page.dart'; // pastikan ini ada

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  bool isLoading = false;

  Future<void> registerUser() async {
    setState(() {
      isLoading = true;
    });

    var uri = Uri.parse("https://dummyjson.com/users/add");

    Map<String, dynamic> body = {
      "firstName": firstNameController.text,
      "lastName": lastNameController.text,
      "age": int.tryParse(ageController.text),
      "email": emailController.text,
    };

    try {
      var response = await http.post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = jsonDecode(response.body);
        String name = data["firstName"];

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Berhasil Mendaftar: $name")),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => TodoPage()),
        );
      } else {
        throw Exception("Registrasi gagal");
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "REGISTRASI USER",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 30),

              TextFormField(
                controller: firstNameController,
                decoration: InputDecoration(hintText: "First Name"),
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: lastNameController,
                decoration: InputDecoration(hintText: "Last Name"),
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(hintText: "Age"),
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(hintText: "Email"),
              ),

              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: isLoading ? null : registerUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text("Daftar"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
