
import 'package:material_ui/material_ui.dart';

enum UserRole { buyer, farmer, donor }

class RoleOption {
  final UserRole role;
  final String label;
  final Color unselectedColor;

  const RoleOption({
    required this.role,
    required this.label,
    required this.unselectedColor,
  });
}

const List<RoleOption> kLoginRoleOptions = [
  RoleOption(
    role: UserRole.buyer,
    label: 'Buyer',
    unselectedColor: Color(0xFFD9D9D9),
  ),
  RoleOption(
    role: UserRole.farmer,
    label: 'Farmer',
    unselectedColor: Color(0xFFD9D9D9),
  ),
  RoleOption(
    role: UserRole.donor,
    label: 'Donor',
    unselectedColor: Color(0xFFF2F2F2),
  ),
];
