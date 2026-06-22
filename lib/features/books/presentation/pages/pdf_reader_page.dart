import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class PdfReaderPage extends ConsumerStatefulWidget {
  final String chapterId;
  const PdfReaderPage({super.key, required this.chapterId});

  @override
  ConsumerState<PdfReaderPage> createState() => _PdfReaderPageState();
}

class _PdfReaderPageState extends ConsumerState<PdfReaderPage> {
  int _currentPage = 1;
  int _totalPages = 45;
  double _zoomLevel = 1.0;
  bool _isDarkMode = false;
  bool _isFullScreen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isFullScreen
          ? null
          : AppBar(
              title: const Text('PDF Reader'),
              actions: [
                IconButton(
                  icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
                  onPressed: () {
                    setState(() {
                      _isDarkMode = !_isDarkMode;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_add_outlined),
                  onPressed: () {
                    _showBookmarkDialog();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.fullscreen),
                  onPressed: () {
                    setState(() {
                      _isFullScreen = !_isFullScreen;
                    });
                  },
                ),
              ],
            ),
      body: Container(
        color: _isDarkMode ? Colors.black : Colors.white,
        child: Column(
          children: [
            // PDF Viewer (Placeholder)
            Expanded(
              child: Center(
                child: Transform.scale(
                  scale: _zoomLevel,
                  child: Container(
                    width: 300,
                    height: 400,
                    decoration: BoxDecoration(
                      color: _isDarkMode ? Colors.grey[900] : Colors.white,
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.picture_as_pdf,
                          size: 64,
                          color: _isDarkMode ? Colors.white : Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Page $_currentPage of $_totalPages',
                          style: TextStyle(
                            color: _isDarkMode ? Colors.white : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Controls
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isDarkMode ? Colors.grey[900] : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Page Navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.zoom_out),
                        onPressed: () {
                          setState(() {
                            if (_zoomLevel > 0.5) _zoomLevel -= 0.1;
                          });
                        },
                      ),
                      Text('${(_zoomLevel * 100).toInt()}%'),
                      IconButton(
                        icon: const Icon(Icons.zoom_in),
                        onPressed: () {
                          setState(() {
                            if (_zoomLevel < 3.0) _zoomLevel += 0.1;
                          });
                        },
                      ),
                      const SizedBox(width: 32),
                      IconButton(
                        icon: const Icon(Icons.skip_previous),
                        onPressed: () {
                          setState(() {
                            if (_currentPage > 1) _currentPage--;
                          });
                        },
                      ),
                      Text('$_currentPage / $_totalPages'),
                      IconButton(
                        icon: const Icon(Icons.skip_next),
                        onPressed: () {
                          setState(() {
                            if (_currentPage < _totalPages) _currentPage++;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Progress Bar
                  LinearProgressIndicator(
                    value: _currentPage / _totalPages,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _isFullScreen
          ? FloatingActionButton(
              onPressed: () {
                setState(() {
                  _isFullScreen = false;
                });
              },
              child: const Icon(Icons.fullscreen_exit),
            )
          : null,
    );
  }

  void _showBookmarkDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Bookmark'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Bookmark Title',
            hintText: 'Optional',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Save bookmark
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bookmark added')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
