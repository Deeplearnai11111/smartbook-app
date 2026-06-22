import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class AdminPanelPage extends ConsumerWidget {
  const AdminPanelPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Management Sections
          _buildSectionCard(
            context,
            title: 'Class Management',
            icon: Icons.class_rounded,
            color: AppTheme.primaryColor,
            items: [
              _buildMenuItem(
                context,
                title: 'View All Classes',
                icon: Icons.list,
                onTap: () {},
              ),
              _buildMenuItem(
                context,
                title: 'Add New Class',
                icon: Icons.add,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Subject Management',
            icon: Icons.subject,
            color: AppTheme.secondaryColor,
            items: [
              _buildMenuItem(
                context,
                title: 'View All Subjects',
                icon: Icons.list,
                onTap: () {},
              ),
              _buildMenuItem(
                context,
                title: 'Add New Subject',
                icon: Icons.add,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Chapter Management',
            icon: Icons.menu_book,
            color: AppTheme.accentColor,
            items: [
              _buildMenuItem(
                context,
                title: 'View All Chapters',
                icon: Icons.list,
                onTap: () {},
              ),
              _buildMenuItem(
                context,
                title: 'Add New Chapter',
                icon: Icons.add,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Student Management',
            icon: Icons.people,
            color: AppTheme.warningColor,
            items: [
              _buildMenuItem(
                context,
                title: 'View All Students',
                icon: Icons.list,
                onTap: () {},
              ),
              _buildMenuItem(
                context,
                title: 'Enroll Students',
                icon: Icons.person_add,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> items,
  }) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(),
          ...items,
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
