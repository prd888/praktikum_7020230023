import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Akun"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration:
                    const InputDecoration(labelText: "Nama Lengkap"),
                validator: (value) =>
                    value!.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                decoration:
                    const InputDecoration(labelText: "Email"),
                validator: (value) =>
                    !value!.contains('@') ? "Email salah" : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: _passController,
                obscureText: true,
                decoration:
                    const InputDecoration(labelText: "Password"),
                validator: (value) =>
                    value!.length < 6
                        ? "Pass minimal 6 karakter"
                        : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: "Konfirmasi Password"),
                validator: (value) {
                  if (value != _passController.text) {
                    return "Password tidak cocok";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Pendaftaran Berhasil"),
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Daftar sekarang"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
