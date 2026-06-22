import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class BookUploadPage extends ConsumerStatefulWidget {
  const BookUploadPage({super.key});

  @override
  ConsumerState<BookUploadPage> createState() => _BookUploadPageState();
}

class _BookUploadPageState extends ConsumerState<BookUploadPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedClass;
  String? _selectedSubject;
  String? _selectedChapter;
  String? _selectedFilePath;
  bool _isUploading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedFilePath = result.files.first.path;
      });
    }
  }

  Future<void> _uploadBook() async {
    if (_formKey.currentState!.validate() && _selectedFilePath != null) {
      setState(() {
        _isUploading = true;
      });

      // TODO: Implement actual upload logic
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isUploading = false;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Book uploaded successfully')),
      );
      context.go('/admin-dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Book'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Class Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Class',
                border: OutlineInputBorder(),
              ),
              value: _selectedClass,
              items: const [
                DropdownMenuItem(value: '1', child: Text('Class 10')),
                DropdownMenuItem(value: '2', child: Text('Class 11')),
                DropdownMenuItem(value: '3', child: Text('Class 12')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedClass = value;
                  _selectedSubject = null;
                  _selectedChapter = null;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a class';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Subject Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Subject',
                border: OutlineInputBorder(),
              ),
              value: _selectedSubject,
              items: const [
                DropdownMenuItem(value: '1', child: Text('Mathematics')),
                DropdownMenuItem(value: '2', child: Text('Science')),
                DropdownMenuItem(value: '3', child: Text('English')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedSubject = value;
                  _selectedChapter = null;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a subject';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Chapter Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Chapter',
                border: OutlineInputBorder(),
              ),
              value: _selectedChapter,
              items: const [
                DropdownMenuItem(value: '1', child: Text('Chapter 1')),
                DropdownMenuItem(value: '2', child: Text('Chapter 2')),
                DropdownMenuItem(value: '3', child: Text('Chapter 3')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedChapter = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a chapter';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Book Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Book Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter book name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Description
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            // File Upload
            Card(
              child: InkWell(
                onTap: _pickFile,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        _selectedFilePath != null
                            ? Icons.check_circle
                            : Icons.cloud_upload,
                        size: 48,
                        color: _selectedFilePath != null
                            ? AppTheme.accentColor
                            : AppTheme.primaryColor,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _selectedFilePath != null
                            ? 'File Selected'
                            : 'Upload PDF File',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_selectedFilePath != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _selectedFilePath!.split('/').last,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Upload Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _uploadBook,
                child: _isUploading
                    ? const CircularProgressIndicator()
                    : const Text('Upload Book'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
