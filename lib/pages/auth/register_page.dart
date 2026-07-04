import 'package:flutter/material.dart';
import 'auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () async {

                  String? result = await auth.register(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  );

                  if(result == null){

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Register Berhasil"),
                      ),
                    );

                    Navigator.pop(context);

                  }else{

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result),
                      ),
                    );

                  }

                },
                child: const Text("Register"),
              )
            ],
          ),
        ),
      ),
    );
  }
}