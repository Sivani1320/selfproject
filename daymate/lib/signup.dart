import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _Signup();
}

class _Signup extends State<Signup> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController pswController = TextEditingController();

  String? nameError;
  String? emailError;
  String? pswError;

  String? validatename(String name) {
    if (RegExp(r'^[1-9]+[@!#$%^&*]$').hasMatch(name)) {
      return 'Name must not contain Special Characters';
    }
    return null;
  }

  String? validateemail(String email) {
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return 'Email must be include special character';
    }
    return null;
  }

  String? validatepasword(String password) {
    if (password.length < 8) {
      return 'Password must be atleast 8 characters long';
    }
    if (!RegExp(r'^(?=.*[A-Z])(?=.*[$%@#*&][0-9]).{8,}$').hasMatch(password)) {
      return 'Password must be include number and special character';
    }
    return null;
  }

  String? _selectedgender;
  bool cpassword = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 176, 119, 135)),
      backgroundColor: const Color.fromARGB(255, 176, 119, 135),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Sign Up',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              ),
              SizedBox(height: 80),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Name',
                ),
              ),
              SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedgender,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  labelText: 'Gender',
                ),
                items: ['Gender', 'Male', 'Female']
                    .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    })
                    .toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedgender = newValue;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  hintText: 'Email',
                  errorText: emailError,
                ),
                onChanged: (value) {
                  setState(() {
                    emailError = validateemail(value);
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                controller: pswController,
                obscureText: !cpassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  hintText: 'Password',
                  errorText: pswError,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        cpassword = !cpassword;
                      });
                    },
                    icon: Icon(
                      cpassword ? Icons.visibility : Icons.visibility_off,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    pswError = validatepasword(value);
                  });
                },
              ),
              SizedBox(height: 80),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    emailError = validateemail(emailController.text);
                    pswError = validatepasword(pswController.text);
                  });
                  if (emailError == null && pswError == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Sign Up Successfully')),
                    );
                    Navigator.pushNamed(context, '/login');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please fill the fields')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 109, 47, 65),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: Text(
                  'Sign up',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
