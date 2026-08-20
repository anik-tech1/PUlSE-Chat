import '../../local/reply_metrics.dart';

class HeuristicEngine {
  static const double _weightResponseRate = 0.30;
  static const double _weightLatencyFit = 0.25;
  static const double _weightTimeAffinity = 0.20;
  static const double _weightPresence = 0.15;
  static const double _weightMomentum = 0.10;

  static double calculateReplyProbability({
    required ReplyMetrics metrics,
    required String presenceStatus,
    DateTime? lastMessageSentAt,
  }) {
    final responseRate = _calculateResponseRate(metrics);
    final latencyFit = _calculateLatencyFit(metrics, lastMessageSentAt);
    final timeAffinity = _calculateTimeAffinity(metrics);
    final presenceSignal = _calculatePresenceSignal(presenceStatus);
    final momentum = _calculateMomentum(metrics);

    final score = _weightResponseRate * responseRate +
        _weightLatencyFit * latencyFit +
        _weightTimeAffinity * timeAffinity +
        _weightPresence * presenceSignal +
        _weightMomentum * momentum;

    return score.clamp(0.0, 1.0);
  }

  static double _calculateResponseRate(ReplyMetrics metrics) {
    if (metrics.totalMessagesSent == 0) return 0.0;
    return metrics.responseRate.clamp(0.0, 1.0);
  }

  static double _calculateLatencyFit(
      ReplyMetrics metrics, DateTime? lastMessageSentAt) {
    if (metrics.replyLatenciesMs.isEmpty || lastMessageSentAt == null) {
      return 0.5;
    }

    final timeSinceLastMessage =
        DateTime.now().difference(lastMessageSentAt).inMilliseconds;
    final sortedLatencies = List<int>.from(metrics.replyLatenciesMs)..sort();

    int countBelow = 0;
    for (final latency in sortedLatencies) {
      if (latency <= timeSinceLastMessage) {
        countBelow++;
      }
    }

    return (countBelow / sortedLatencies.length).clamp(0.0, 1.0);
  }

  static double _calculateTimeAffinity(ReplyMetrics metrics) {
    final currentHour = DateTime.now().hour;
    final histogram = metrics.activeHourHistogram;

    if (histogram.every((count) => count == 0)) return 0.5;

    final maxActivity = histogram.reduce((a, b) => a > b ? a : b);
    if (maxActivity == 0) return 0.5;

    return (histogram[currentHour] / maxActivity).clamp(0.0, 1.0);
  }

  static double _calculatePresenceSignal(String status) {
    switch (status) {
      case 'online':
        return 1.0;
      case 'away':
        return 0.5;
      case 'offline':
      default:
        return 0.15;
    }
  }

  static double _calculateMomentum(ReplyMetrics metrics) {
    if (metrics.replyLatenciesMs.length < 3) return 0.3;

    final recentLatencies =
        metrics.replyLatenciesMs.skip(metrics.replyLatenciesMs.length - 5).toList();
    if (recentLatencies.isEmpty) return 0.3;

    final avgRecentLatency =
        recentLatencies.reduce((a, b) => a + b) / recentLatencies.length;
    final threshold = const Duration(minutes: 30).inMilliseconds;

    if (avgRecentLatency < threshold * 0.5) return 1.0;
    if (avgRecentLatency < threshold) return 0.7;
    if (avgRecentLatency < threshold * 2) return 0.4;
    return 0.1;
  }
}
