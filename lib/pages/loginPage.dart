import 'package:flutter/material.dart';
import 'package:krishi_sahayog/model/user_role_model.dart';
import 'package:krishi_sahayog/pages/dashboard.dart';
import 'package:krishi_sahayog/widgets/role_option_tile.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  UserRole _selectedRole = UserRole.buyer;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _contactController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onRoleTap(UserRole role) {
    setState(() {
      _selectedRole = role;
    });
  }

  void _onForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password recovery coming soon.')),
    );
  }

  void _onLoginTap() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
    );
  }

