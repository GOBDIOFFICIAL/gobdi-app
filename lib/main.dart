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
      title: 'GOBDI Official',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.directions_car,
                  size: 100,
                  color: Colors.green,
                ),
                const SizedBox(height: 15),
                const Text(
                  'GOBDI',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    letterSpacing: 3,
                  ),
                ),
                const Text(
                  'OFFICIAL APP',
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 4,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Welcome to GOBDI',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your Journey, Our Priority.',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const PassengerRegistration(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'GET STARTED',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('BECOME A DRIVER'),
                  ),
                ),

                const SizedBox(height: 35),
                const Text(
                  'Transport • Delivery • Opportunities',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Starting in Burundi 🇧🇮',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PassengerRegistration extends StatefulWidget {
  const PassengerRegistration({super.key});

  @override
  State<PassengerRegistration> createState() =>
      _PassengerRegistrationState();
}

class _PassengerRegistrationState
    extends State<PassengerRegistration> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool acceptedTerms = false;
  bool hidePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  Widget inputField(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool password = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        obscureText: password && hidePassword,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'This field is required';
          }

          if (label == 'Phone Number' &&
              value.replaceAll(' ', '').length < 8) {
            return 'Enter a valid phone number';
          }

          if (label == 'Email Address' &&
              !value.contains('@')) {
            return 'Enter a valid email address';
          }

          if (label == 'Password' && value.length < 8) {
            return 'Password must have at least 8 characters';
          }

          if (label == 'Confirm Password' &&
              value != passwordController.text) {
            return 'Passwords do not match';
          }

          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.green),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          suffixIcon: password
              ? IconButton(
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  void registerPassenger() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept Terms and Conditions'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Registration form completed! Account service coming soon.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Passenger Registration',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Center(
                  child: Icon(
                    Icons.person_add_alt_1,
                    size: 65,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 15),

                const Center(
                  child: Text(
                    'Join GOBDI Today!',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Center(
                  child: Text(
                    'Create your passenger account',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                inputField(
                  'Full Name',
                  Icons.person,
                  nameController,
                ),

                inputField(
                  'Phone Number',
                  Icons.phone,
                  phoneController,
                  keyboard: TextInputType.phone,
                ),

                inputField(
                  'Email Address',
                  Icons.email,
                  emailController,
                  keyboard: TextInputType.emailAddress,
                ),

                inputField(
                  'Password',
                  Icons.lock,
                  passwordController,
                  password: true,
                ),

                inputField(
                  'Confirm Password',
                  Icons.lock_outline,
                  confirmController,
                  password: true,
                ),

                CheckboxListTile(
                  value: acceptedTerms,
                  activeColor: Colors.green,
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'I agree to Terms and Conditions',
                    style: TextStyle(fontSize: 13),
                  ),
                  onChanged: (value) {
                    setState(() {
                      acceptedTerms = value ?? false;
                    });
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: registerPassenger,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: const Text(
                      'CREATE ACCOUNT',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'GOBDI 🇧🇮',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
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
