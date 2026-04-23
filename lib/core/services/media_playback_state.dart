class MediaPlaybackState {
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final bool buffering;

  const MediaPlaybackState({
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.buffering = false,
  });
}
