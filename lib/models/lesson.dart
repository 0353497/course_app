class Lesson {
  final String name;
  final Duration duration;
  final String previewImgVideo;
  final Duration progress;
  final bool isLocked;
  final bool isFavorite;

  //if watched more than 80% mark it as done
  bool get hasWatched =>
      progress.inMilliseconds >= (duration.inMilliseconds * 0.8);

  Lesson({
    required this.name,
    required this.duration,
    required this.previewImgVideo,
    this.progress = Duration.zero,
    this.isLocked = false,
    this.isFavorite = false,
  });
}
