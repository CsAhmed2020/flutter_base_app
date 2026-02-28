import 'dart:async';

class LiveFeedService {
  static final LiveFeedService _instance =
  LiveFeedService._internal();

  factory LiveFeedService() => _instance;

  LiveFeedService._internal();

  final StreamController<String> _controller =
  StreamController.broadcast();

  Stream<String> get feedStream => _controller.stream;

  void start() {
    Timer.periodic(const Duration(seconds: 2), (timer) {
      _controller.add("New game event #${timer.tick}");
    });
  }
}