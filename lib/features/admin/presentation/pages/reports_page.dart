import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class ReportsPage extends ConsumerWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Report Types
          _buildReportCard(
            context,
            title: 'Student Report',
            description: 'Individual student performance and progress',
            icon: Icons.person,
            color: AppTheme.primaryColor,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          _buildReportCard(
            context,
            title: 'Class Report',
            description: 'Class-wise performance statistics',
            icon: Icons.class_rounded,
            color: AppTheme.secondaryColor,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          _buildReportCard(
            context,
            title: 'Quiz Report',
            description: 'Quiz attempt statistics and results',
            icon: Icons.quiz,
            color: AppTheme.accentColor,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          _buildReportCard(
            context,
            title: 'Reading Report',
            description: 'Book reading time and completion rates',
            icon: Icons.menu_book,
            color: AppTheme.warningColor,
            onTap: () {},
          ),
          const SizedBox(height: 24),

          // Export Options
          const Text(
            'Export Options',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildExportButton(
                  context,
                  label: 'PDF',
                  icon: Icons.picture_as_pdf,
                  color: AppTheme.errorColor,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildExportButton(
                  context,
                  label: 'Excel',
                  icon: Icons.table_chart,
                  color: AppTheme.primaryColor,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildExportButton(
                  context,
                  label: 'CSV',
                  icon: Icons.description,
                  color: AppTheme.accentColor,
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.1),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExportButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
