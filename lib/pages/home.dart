import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway_fashion/pages/Models.dart';
import 'package:runway_fashion/pages/customes/CustomCategory.dart';
import 'package:runway_fashion/pages/customes/customappbar.dart';
import 'package:video_player/video_player.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late VideoPlayerController _controller;
  bool _isVideoInitialized = false;
  bool _isVideoError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    try {
      // Ensure we're using the correct path format
      _controller = VideoPlayerController.asset(
        "Images/category/Homevideo.mp4",
      );

      // Add listeners for better error handling
      _controller.addListener(() {
        if (_controller.value.hasError && mounted) {
          setState(() {
            _isVideoError = true;
            _errorMessage =
                'Video playback error: ${_controller.value.errorDescription}';
          });
        }
      });

      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.play();

      if (mounted) {
        setState(() {
          _isVideoInitialized = true;
          _isVideoError = false;
        });
      }
    } catch (error) {
      // Handle initialization errors
      if (mounted) {
        setState(() {
          _isVideoInitialized = false;
          _isVideoError = true;
          _errorMessage = 'Failed to load video: $error';
        });
      }
      // Log the error for debugging
      print('Video initialization error: $error');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Categorylist> mylist = [
    Categorylist(image: "Images/category/image.png", name: "Women"),
    Categorylist(image: "Images/category/image 2.png", name: "men"),
    Categorylist(image: "Images/category/image 3.png", name: "kids"),
    Categorylist(image: "Images/category/image 4.png", name: "deals"),
    Categorylist(image: "Images/category/image 5.png", name: "Health"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Customappbar(
        preicon: Icons.list,
        title: "RunWay",
        sericon: Icons.notifications,
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (_isVideoInitialized && !_isVideoError)
              AspectRatio(aspectRatio: 0.87, child: VideoPlayer(_controller))
            else if (_isVideoError)
              // Show error message when video fails to load
              Container(
                height: 200,
                color: Colors.black12,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 48,
                    ),
                    const SizedBox(height: 10),
                    const Text('Unable to load video'),
                    const SizedBox(height: 5),
                    Text(
                      _errorMessage,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _initializeVideoPlayer,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
            else
              // Show loading state
              Container(
                height: 200,
                color: Colors.black12,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text('Loading video...'),
                  ],
                ),
              ),
            Gap(40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text(
                    "Categories",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
                Gap(20),
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: ListView.builder(
                    padding: EdgeInsets.all(5),
                    scrollDirection: Axis.horizontal,
                    itemCount: mylist.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => Categories(),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Image.asset(mylist[index].image),
                              ),
                              Gap(5),
                              Text(
                                mylist[index].name,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
