import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Gallery Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Gallery Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> images = [
    'assets/images/local1.jpg',
    'assets/images/local2.jpg',
    'assets/images/local3.jpg',
    'assets/images/local4.jpg',
    'assets/images/local5.jpg',
    'https://picsum.photos/400/300?random=1',
    'https://picsum.photos/400/300?random=2',
    // добавьте свои пути или URL
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.image, size: 28),
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            final src = images[index];
            final isNetwork = src.startsWith('http');
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 150,
                child: isNetwork
                    ? Image.network(
                        src,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(child: CircularProgressIndicator());
                        },
                        errorBuilder: (c, e, st) => const Center(child: Icon(Icons.broken_image)),
                      )
                    : Image.asset(
                        src,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, st) => const Center(child: Icon(Icons.broken_image)),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
