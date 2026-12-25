import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Media {
  const Media(this.title, this.url);
  final String title;
  final String url;
}

// নিজের ভিডিও ও গানের লিংক এখানে দিন (নমুনা লিংক দেওয়া আছে)।
const videos = [
  Media('নমুনা ভিডিও',
      'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
];
const songs = [
  Media('নমুনা গান',
      'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'),
];

class MediaList extends StatelessWidget {
  const MediaList(
      {super.key, required this.title, required this.items, required this.icon});
  final String title;
  final List<Media> items;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, i) => ListTile(
            leading: Icon(icon),
            title: Text(items[i].title),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PlayerPage(items[i])),
            ),
          ),
        ),
      );
}

class PlayerPage extends StatefulWidget {
  const PlayerPage(this.media, {super.key});
  final Media media;

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late final VideoPlayerController _c;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _c = VideoPlayerController.networkUrl(Uri.parse(widget.media.url));
    _c.initialize().then((_) {
      if (!mounted) return;
      setState(() {});
      _c.play();
    }).catchError((_) {
      if (mounted) setState(() => _failed = true);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.media.title)),
        body: Center(
          child: _failed
              ? const Text('চালানো যায়নি। ইন্টারনেট ও লিংক দেখুন।')
              : !_c.value.isInitialized
                  ? const CircularProgressIndicator()
                  : ValueListenableBuilder(
                      valueListenable: _c,
                      builder: (context, value, _) => Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // গানের ক্ষেত্রে ভিডিওর মাপ শূন্য থাকে
                          if (value.size.width > 0)
                            Flexible(
                              child: AspectRatio(
                                  aspectRatio: value.aspectRatio,
                                  child: VideoPlayer(_c)),
                            )
                          else
                            const Icon(Icons.music_note, size: 120),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: VideoProgressIndicator(_c,
                                allowScrubbing: true),
                          ),
                          IconButton.filled(
                            iconSize: 40,
                            tooltip: value.isPlaying ? 'থামান' : 'চালান',
                            icon: Icon(value.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow),
                            onPressed: () =>
                                value.isPlaying ? _c.pause() : _c.play(),
                          ),
                        ],
                      ),
                    ),
        ),
      );
}
