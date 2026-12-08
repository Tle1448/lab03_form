import 'package:flutter/material.dart';
import 'validators.dart';

void main() {
  runApp(const LabL3App());
}

class LabL3App extends StatelessWidget {
  const LabL3App({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF66538D);
    const background = Color(0xFFFFF8FC);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab L3',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          surface: background,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          surfaceTintColor: background,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Color(0xFF202027),
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          labelStyle: TextStyle(fontSize: 14),
          floatingLabelStyle: TextStyle(fontSize: 14),
          errorStyle: TextStyle(fontSize: 11, height: 1.1),
          contentPadding: EdgeInsets.only(top: 8, bottom: 5),
          border: UnderlineInputBorder(),
        ),
      ),
      home: const RegisterPage(),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();

  int _count = 0;

  @override
  void dispose() {
    for (final controller in [_name, _id, _email, _year]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.text.trim();
    final id = _id.text.trim();

    setState(() {
      _count++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Registered: $name ($id)'),
      ),
    );

    for (final controller in [_name, _id, _email, _year]) {
      controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L3 · 67103382'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Name',
              ),
              validator: validateName,
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _id,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Student ID',
              ),
              validator: validateStudentId,
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
              validator: validateEmail,
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: _year,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Year',
              ),
              validator: validateYear,
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: _register,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF66538D),
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                child: const Text('Register'),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Registered: $_count',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF202027),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
