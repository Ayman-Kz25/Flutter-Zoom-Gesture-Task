import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Gallery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.tealAccent),
      ),
      debugShowCheckedModeBanner: false,
      home: Gallery(),
    );
  }
}

class Gallery extends StatefulWidget {
  const Gallery({super.key});

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  double scale = 1.0;
  int currentIndex = 0;
  final List<String> images = [
    'assets/images/2.jpg',
    'assets/images/3.png',
    'assets/images/4.png',
    'assets/images/5.png',
    'assets/images/6.png',
  ];
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Gallery"),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: GestureDetector(
        onScaleUpdate: (details) {
          setState(() {
            scale = details.scale.clamp(0.5, 0.3);
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Transform.scale(
                scale: scale,
                child: Image.asset(
                  images[currentIndex],
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.zoom_out_outlined, color: theme.primaryColor,),
                  onPressed: () {
                    setState(() {
                      scale = (scale - 0.1).clamp(0.5, 3.0);
                    });
                  },
                ),
                IconButton(
                  icon: Icon(Icons.zoom_in_outlined, color: theme.primaryColor,),
                  onPressed: () {
                    setState(() {
                      scale = (scale + 0.1).clamp(0.5, 3.0);
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
