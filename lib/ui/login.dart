import 'package:flutter/material.dart';
import 'homepage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});


  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordVisible = false;
  bool isLoggedIn = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Sign In", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                SizedBox(height: 30),
                TextFormField(
                  controller: _username,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Username tidak boleh kosong'; 
                    }
                    return null; 
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person), 
                    labelText: 'Username', 
                    border: OutlineInputBorder()),
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _password,
                  obscureText: !_isPasswordVisible,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Password tidak boleh kosong';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock), 
                    labelText: 'Password', 
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    }, icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off))),
                ),
                SizedBox(height: 15),
                ElevatedButton(onPressed: () {
                    String username = _username.text;
                    String password = _password.text;
                    if(_formKey.currentState!.validate()) {
                      if (username == 'Assa' && password == '160') {
                        setState(() {
                          isLoggedIn = true;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Login Berhasil'), backgroundColor: Colors.green),
                        );
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage(userValue: _username.text)));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Login Gagal'), backgroundColor: Colors.red),
                        );
                      }
                    }
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,        
                  foregroundColor: Colors.white,    
                  minimumSize: Size(double.infinity, 50), 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5), 
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                child: Text('Sign In'))
              ],
            ),
          ),
        ),
      ),
    );
  }
}