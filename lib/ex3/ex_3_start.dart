import 'package:flutter/material.dart';

List<String> images = [
  "lib/ex3/w4-s2/bird.jpg",
  "lib/ex3/w4-s2/bird2.jpg",
  "lib/ex3/w4-s2/insect.jpg",
  "lib/ex3/w4-s2/girl.jpg",
  "lib/ex3/w4-s2/man.jpg",
];

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ?
      home: DisplayImage(),
    ));

class DisplayImage extends StatefulWidget {

  const DisplayImage({
    super.key,
  });

  @override
  State<DisplayImage> createState() => _DisplayImageState();
}

class _DisplayImageState extends State<DisplayImage> {
  int currentImageIndex = 0;
 void previousImage(){
  setState(() {
    currentImageIndex = (currentImageIndex - 1) % images.length;
  });
 }
 void nextImage (){
  setState(() {
    currentImageIndex = (currentImageIndex + 1) % images.length;  
  });
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: previousImage,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: nextImage,
            ),
          ),
        ],
      ),
      body: Image.asset(images[currentImageIndex]),
    );
  }
}