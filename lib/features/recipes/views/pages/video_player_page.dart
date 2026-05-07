import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayer extends StatefulWidget {
  final String videoUrl;

  const VideoPlayer({Key? key, required this.videoUrl}) : super(key: key);

  @override
  VideoPlayerState createState() => VideoPlayerState();
}

class VideoPlayerState extends State<VideoPlayer> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  bool _isFullscreen = false;
  double _scaleFactor = 1.0;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
    if (videoId == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Error'),
            content: const Text('Invalid video URL'),
            actions:[
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      });
    } else {
      _controller = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          isLive: false,
          loop: false,
          forceHD: false,
          enableCaption: true,
        ),
      )..addListener(_listener);
    }
  }

  void _listener() {
    if (_controller.value.isFullScreen != _isFullscreen) {
      setState(() {
        _isFullscreen = _controller.value.isFullScreen;
      });

      if (!_controller.value.isFullScreen) {
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isFullscreen
          ? null
          : AppBar(
              title: const Text('Video Player'),
              backgroundColor: Colors.red[700],
            ),
      body: InteractiveViewer(
        // Wrap with InteractiveViewer for pinch-to-zoom functionality
        boundaryMargin: const EdgeInsets.all(100),
        minScale: 0.1,
        maxScale: 1.6,
        child: GestureDetector(
          onDoubleTap: _handleDoubleTap,
          child: Center(
            child: YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: Colors.red,
              progressColors: const ProgressBarColors(
                playedColor: Colors.red,
                handleColor: Colors.redAccent,
              ),
              onReady: () {
                _isPlayerReady = true;
              },
              onEnded: (data) {
                _controller
                    .load(YoutubePlayer.convertUrlToId(widget.videoUrl) ?? '');
              },
            ),
          ),
        ),
      ),
    );
  }

  void _handleDoubleTap() {
    // Get current video position
    final currentPosition = _controller.value.position;

    // seek duration 10 seconds
    const seekDuration = Duration(seconds: 10);

    // Check if video is playing
    if (_controller.value.isPlaying) {
      // seek forward by seekDuration
      _controller.seekTo(currentPosition + seekDuration);
    } else {
      //seek backward by seekDuration
      _controller.seekTo(currentPosition - seekDuration);
    }
  }

  @override
  void deactivate() {
    _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }
}
