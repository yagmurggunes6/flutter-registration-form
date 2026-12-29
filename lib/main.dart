import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const RegisterPage(),
    );
  }
}
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() {
    return _RegisterPageState();
  }
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController =
    TextEditingController();
    final TextEditingController passwordController =
    TextEditingController();
    bool nameError = false;
    bool passwordEmptyError = false;
    bool passwordLengthError = false;
    bool isPasswordHidden = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Up"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
        TextField(
  controller: nameController,
  decoration: InputDecoration(
    labelText: "Your Name",
    border: OutlineInputBorder(),
    errorText: nameError
        ? "Name field cannot be empty"
        : null,
  ),
),
const SizedBox(height: 64),
TextField(
  controller: passwordController,
  obscureText: isPasswordHidden,
 decoration: InputDecoration(
  labelText: "Password",
  border: OutlineInputBorder(),
  errorText: passwordEmptyError
      ? "Password field cannot be empty"
      : passwordLengthError
          ? "Password must be exactly 10 characters long"
          : null,
          suffixIcon: IconButton(
  icon: Icon(
    isPasswordHidden ? Icons.visibility_off : Icons.visibility,
  ),
  onPressed: () {
    setState(() {
      isPasswordHidden = !isPasswordHidden;
    });
  },
),
),
),
const SizedBox(height: 32),
SizedBox(width : double.infinity,
             child:ElevatedButton(
             onPressed: () {
  setState(() {
    nameError = nameController.text.isEmpty;

    passwordEmptyError =
        passwordController.text.isEmpty;

    passwordLengthError =
        passwordController.text.length != 10;
  });

  if (nameError) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Name field cannot be empty!"),
      ),
    );
  } else if (passwordEmptyError) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Password field cannot be empty!"),
      ),
    );
  } else if (passwordLengthError) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Password must be exactly 10 characters long!"),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registration successful!"),
      ),
    );
  }
},


  child: const Text("Sign Up"),
),
),
          ],
        ),
      ),
    );
  }
}
