import 'package:flutter/material.dart';
import 'package:demo/core/style/app_colors_extension.dart';
import 'package:demo/widgets/common_widget.dart';

/// Example screen demonstrating how to use CommonSearchField
class CommonSearchFieldExample extends StatefulWidget {
  const CommonSearchFieldExample({super.key});

  @override
  State<CommonSearchFieldExample> createState() =>
      _CommonSearchFieldExampleState();
}

class _CommonSearchFieldExampleState extends State<CommonSearchFieldExample> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: CommonAppBar(
        title: 'CommonSearchField Example',
        backgroundColor: colors.background,
        foregroundColor: colors.onSurface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic search field
            Text(
              'Basic Search Field:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            const CommonSearchField(hintText: 'Tìm kiếm cơ bản...'),

            const SizedBox(height: 24),

            // Search field with controller
            Text(
              'Search Field with Controller:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            CommonSearchField(
              hintText: 'Tìm kiếm với controller...',
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Search field with custom height
            Text(
              'Search Field with Custom Height:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            const CommonSearchField(
              hintText: 'Tìm kiếm với chiều cao tùy chỉnh...',
              height: 60,
            ),

            const SizedBox(height: 24),

            // Search field disabled
            Text(
              'Search Field Disabled:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            const CommonSearchField(
              hintText: 'Tìm kiếm bị vô hiệu hóa...',
              enabled: false,
            ),

            const SizedBox(height: 24),

            // Display search query
            if (_searchQuery.isNotEmpty) ...[
              Text(
                'Search Query:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _searchQuery,
                  style: TextStyle(fontSize: 14, color: colors.onSurface),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
