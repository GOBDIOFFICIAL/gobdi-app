import 'package:flutter/material.dart';

void main() {
  runApp(const GobdiApp());
}

class GobdiApp extends StatelessWidget {
  const GobdiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GOBDI',
      theme: ThemeData(
        primaryColor: const Color(0xFF00843D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00843D),
        ),
        useMaterial3: true,
      ),
      home: const DriverRegistrationPage(),
    );
  }
}

class DriverRegistrationPage extends StatefulWidget {
  const DriverRegistrationPage({super.key});

  @override
  State<DriverRegistrationPage> createState() =>
      _DriverRegistrationPageState();
}

class _DriverRegistrationPageState
    extends State<DriverRegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final plateController = TextEditingController();
  final licenceController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String vehicleType = 'Car';
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    plateController.dispose();
    licenceController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF00843D)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  Widget buildField(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool email = false,
    bool password = false,
    bool confirmPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: password
            ? hidePassword
            : confirmPassword
                ? hideConfirmPassword
                : false,
        keyboardType: email
            ? TextInputType.emailAddress
            : TextInputType.text,
        decoration: inputDecoration(label, icon).copyWith(
          suffixIcon: password || confirmPassword
              ? IconButton(
                  icon: Icon(
                    (password ? hidePassword : hideConfirmPassword)
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      if (password) {
                        hidePassword = !hidePassword;
                      } else {
                        hideConfirmPassword = !hideConfirmPassword;
                      }
                    });
                  },
                )
              : null,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'This field is required';
          }
          if (email &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
            return 'Enter a valid email address';
          }
          if (password && value.length < 6) {
            return 'Password must be at least 6 characters';
          }
          if (confirmPassword && value != passwordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    );
  }

  void registerDriver() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Registration form completed! Database connection coming soon.',
          ),
          backgroundColor: Color(0xFF00843D),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F4),
      appBar: AppBar(
        title: const Text(
          'GOBDI DRIVER',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF00843D),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.local_taxi,
                  size: 75,
                  color: Color(0xFF00843D),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Become a GOBDI Driver',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Register today and start your journey with GOBDI Burundi.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),

                buildField('Full Name', Icons.person, nameController),
                buildField('Phone Number', Icons.phone, phoneController),
                buildField(
                  'Email Address',
                  Icons.email,
                  emailController,
                  email: true,
                ),

                const Text(
                  'Select Vehicle Type',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  initialValue: vehicleType,
                  decoration: inputDecoration(
                    'Vehicle Type',
                    Icons.directions_car,
                  ),
                  items: ['Car', 'Motorcycle', 'Bicycle']
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      vehicleType = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                buildField(
                  'Vehicle Plate Number',
                  Icons.confirmation_number,
                  plateController,
                ),
                buildField(
                  'Driving Licence Number',
                  Icons.badge,
                  licenceController,
                ),
                buildField(
                  'Password',
                  Icons.lock,
                  passwordController,
                  password: true,
                ),
                buildField(
                  'Confirm Password',
                  Icons.lock_outline,
                  confirmPasswordController,
                  confirmPassword: true,
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: registerDriver,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00843D),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'REGISTER AS DRIVER',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'GOBDI 🇧🇮 - Connecting Burundi',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF00843D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



