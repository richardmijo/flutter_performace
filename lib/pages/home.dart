import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfo Example App 📈')),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _ActionCard(
              title: 'Low Perfo',
              description: 'Screen with low performance',
              assetName: 'images/low-performance.png',
              onTap: () => context.push('/low'),
            ),
            const SizedBox(height: 20),
            _ActionCard(
              title: 'High Perfo',
              description: 'Screen with high performance',
              assetName: 'images/performance.png',
              onTap: () => context.push('/high'),
            ),
            const SizedBox(height: 20),
            _ActionCard(
              title: 'Network',
              description: 'show the network field example',
              assetName: 'images/global.png',
              onTap: () => context.push('/network'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String description;
  final String assetName;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.description,
    required this.assetName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Image.asset(assetName, height: 100),
              const SizedBox(height: 10),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 5),
              Text(description),
            ],
          ),
        ),
      ),
    );
  }
}
