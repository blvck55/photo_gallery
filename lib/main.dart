import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gallery',
      debugShowCheckedModeBanner: false,
      home: GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Photo Gallery"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // ROW 1
            Row(
              children: [
                Expanded(child: myImage("https://images.pexels.com/photos/2568539/pexels-photo-2568539.jpeg")),
                Expanded(child: myImage("https://images.pexels.com/photos/755298/pexels-photo-755298.jpeg")),
              ],
            ),

            // ROW 2
            Row(
              children: [
                Expanded(child: myImage("https://images.pexels.com/photos/241316/pexels-photo-241316.jpeg")),
                Expanded(child: myImage("https://images.pexels.com/photos/1402787/pexels-photo-1402787.jpeg")),
              ],
            ),

            // ROW 3
            Row(
              children: [
                Expanded(child: myImage("https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg")),
                Expanded(child: myImage("https://images.pexels.com/photos/1545743/pexels-photo-1545743.jpeg")),
              ],
            ),

            // ROW 4
            Row(
              children: [
                Expanded(child: myImage("https://images.pexels.com/photos/337909/pexels-photo-337909.jpeg")),
                Expanded(child: myImage("https://images.pexels.com/photos/244206/pexels-photo-244206.jpeg")),
              ],
            ),

            // ROW 5
            Row(
              children: [
                Expanded(child: myImage("https://images.pexels.com/photos/3156482/pexels-photo-3156482.jpeg")),
                Expanded(child: myImage("https://images.pexels.com/photos/528426/pexels-photo-528426.jpeg")),
              ],
            ),

          ],
        ),
      ),
    );
  }

  // Simple image widget
  Widget myImage(String url) {
    return Container(
      margin: EdgeInsets.all(8),
      height: 500, 
      child: Image.network(
        url,
        fit: BoxFit.cover,
      ),
    );
  }
}