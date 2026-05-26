import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Video Downloader',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  bool loading = false;
  String result = "";

  Future<void> analyzeVideo() async {
    setState(() {
      loading = true;
      result = "";
    });

    try {
      final response = await Dio().get(
        "https://YOUR_RENDER_URL/video",
        queryParameters: {"url": controller.text},
      );

      setState(() {
        result = response.data.toString();
      });
    } catch (e) {
      setState(() {
        result = "Error: $e";
      });
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Downloader"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Paste video link...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: analyzeVideo,
                child: const Text("Analyze"),
              ),
            ),

            const SizedBox(height: 30),

            if (loading) const CircularProgressIndicator(),

            if (result.isNotEmpty) Text(result),
          ],
        ),
      ),
    );
  }
}
