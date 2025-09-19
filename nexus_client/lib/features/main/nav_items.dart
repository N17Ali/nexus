import 'package:flutter/material.dart';

class NavItem {
  final String label;
  final IconData icon;
  final String route;
  final List<String> permissions;

  NavItem({
    required this.label,
    required this.icon,
    required this.route,
    required this.permissions,
  });
}

final List<NavItem> navItems = [
  NavItem(
    label: 'داشبورد',
    icon: Icons.dashboard_outlined,
    route: '/dashboard',
    permissions: ["Permissions.Production.View"],
  ),
  NavItem(
    label: 'سایت‌ها',
    icon: Icons.factory_outlined,
    route: '/sites',
    permissions: ["Permissions.Sites.View", "Permissions.Sites.Manage"],
  ),
  NavItem(
    label: 'تولید',
    icon: Icons.precision_manufacturing_outlined,
    route: '/production',
    permissions: [
      "Permissions.Production.View",
      "Permissions.Production.Manage",
    ],
  ),
  NavItem(
    label: 'کاربران',
    icon: Icons.people_alt_outlined,
    route: '/users',
    permissions: ["Permissions.Users.View", "Permissions.Users.Manage"],
  ),
];
