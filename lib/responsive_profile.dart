import 'package:flutter/material.dart';

class ResponsiveProfilePage extends StatelessWidget {
  const ResponsiveProfilePage({
    super.key,
    required this.onThemeChanged,
  });

  final VoidCallback onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final padding = screenSize.width < 600 ? 16.0 : 32.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Profile'),
        actions: [
          IconButton(
            onPressed: onThemeChanged,
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return OrientationBuilder(
            builder: (context, orientation) {
              final isWide = constraints.maxWidth >= 600 ||
                  orientation == Orientation.landscape;
              final content = isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(child: _ProfileHeader()),
                        SizedBox(width: 24),
                        Expanded(child: _ProfileInfo()),
                      ],
                    )
                  : const Column(
                      children: [
                        _ProfileHeader(),
                        SizedBox(height: 20),
                        _ProfileInfo(),
                      ],
                    );

              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(padding),
                  child: content,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              child: Icon(
                Icons.person,
                size: 48,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Nama Mahasiswa',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informasi',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Ilmu Komputer',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Universitas Lampung',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Tampilan ini menyesuaikan ruang yang tersedia.',
                style: textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
