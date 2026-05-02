import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

void main() {
  runApp(const MyLiveTVApp());
}

class MyLiveTVApp extends StatelessWidget {
  const MyLiveTVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live TV App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const LiveTVHomePage(title: 'BD Live TV'),
    );
  }
}

class LiveTVHomePage extends StatefulWidget {
  const LiveTVHomePage({super.key, required this.title});
  final String title;

  @override
  State<LiveTVHomePage> createState() => _LiveTVHomePageState();
}

class _LiveTVHomePageState extends State<LiveTVHomePage> {
  // ভিডিও কন্ট্রোলার
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;

  // স্যাম্পল লাইভ স্ট্রিমিং লিঙ্ক (HLS format - .m3u8)
  final String _liveUrl = "https://demo.unified-streaming.com/k8s/live/stable/sintel.isml/.m3u8";

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  // প্লেয়ার সেটআপ ফাংশন
  void _initializePlayer() async {
    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(_liveUrl));
    
    await _videoPlayerController!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true,
      isLive: true, // লাইভ টিভির জন্য এটি গুরুত্বপূর্ণ
      looping: false,
      aspectRatio: 16 / 9,
      errorBuilder: (context, errorMessage) {
        return Center(child: Text(errorMessage, style: const TextStyle(color: Colors.white)));
      },
    );
    setState(() {});
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ভিডিও প্লেয়ার সেকশন
          Container(
            height: 250,
            color: Colors.black,
            child: _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized
                ? Chewie(controller: _chewieController!)
                : const Center(child: CircularProgressIndicator()),
          ),
          
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "এখন দেখছেন: লাইভ স্পোর্টস/নিউজ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // চ্যানেলের লিস্ট (নিচে আরও চ্যানেল যোগ করার জন্য)
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.tv, color: Colors.red),
                  title: Text('Channel Name ${index + 1}'),
                  subtitle: const Text('Live Streaming now...'),
                  trailing: const Icon(Icons.play_circle_fill),
                  onTap: () {
                    // এখানে নতুন লিঙ্ক সেট করার লজিক লিখতে পারেন
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}