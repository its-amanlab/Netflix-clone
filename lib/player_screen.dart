import 'package:material_ui/material_ui.dart';

import 'dart:async';

class PlayerScreen extends StatefulWidget {
  final String movieTitle;
  final String movieImage;

  const PlayerScreen({
    super.key,
    this.movieTitle = "Avatar: Fire and Ash",
    this.movieImage = "assets/avatar.jpeg",
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  bool isPlaying = false;

  double currentPosition = 0;
  final double totalDuration = 1370;

  Timer? playbackTimer;

  void togglePlayPause() {
    setState(() {
      isPlaying = !isPlaying;
    });

    if (isPlaying) {
      startPlayback();
    } else {
      playbackTimer?.cancel();
    }
  }

  void startPlayback() {
    playbackTimer?.cancel();

    playbackTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        if (currentPosition < totalDuration) {
          currentPosition++;
        } else {
          isPlaying = false;
          timer.cancel();
        }
      });
    });
  }

  void seekForward() {
    setState(() {
      currentPosition = (currentPosition + 10).clamp(0, totalDuration);
    });
  }

  void seekBackward() {
    setState(() {
      currentPosition = (currentPosition - 10).clamp(0, totalDuration);
    });
  }

  String formatTime(double seconds) {
    int minutes = seconds.toInt() ~/ 60;
    int remainingSeconds = seconds.toInt() % 60;

    return "$minutes:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    playbackTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),

                  Expanded(
                    child: Text(
                      widget.movieTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.cast, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Video area
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final controlSize = constraints.maxWidth < 400 ? 35.0 : 48.0;

                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      // Movie poster background
                      Positioned.fill(
                        child: Image.asset(
                          widget.movieImage,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFF242424),
                              child: const Center(
                                child: Icon(
                                  Icons.movie,
                                  color: Colors.white54,
                                  size: 80,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Dark overlay
                      Positioned.fill(
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.55),
                        ),
                      ),

                      // Playback controls
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: seekBackward,
                            icon: Icon(
                              Icons.replay_10,
                              color: Colors.white,
                              size: controlSize,
                            ),
                          ),

                          const SizedBox(width: 20),

                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: togglePlayPause,
                              icon: Icon(
                                isPlaying ? Icons.pause : Icons.play_arrow,
                                color: Colors.white,
                                size: controlSize + 15,
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          IconButton(
                            onPressed: seekForward,
                            icon: Icon(
                              Icons.forward_10,
                              color: Colors.white,
                              size: controlSize,
                            ),
                          ),
                        ],
                      ),

                      // Demo label
                      Positioned(
                        bottom: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            "PLAYER DEMO",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Playback progress
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Column(
                children: [
                  Slider(
                    value: currentPosition,
                    min: 0,
                    max: totalDuration,
                    activeColor: const Color(0xFFE50914),
                    inactiveColor: Colors.white30,
                    onChanged: (value) {
                      setState(() {
                        currentPosition = value;
                      });
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatTime(currentPosition),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),

                      Text(
                        "-${formatTime(totalDuration - currentPosition)}",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Bottom information
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 5, 20, 25),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.movieTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          "Now playing • Demo version",
                          style: TextStyle(color: Colors.white54, fontSize: 13),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.subtitles,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.settings,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
