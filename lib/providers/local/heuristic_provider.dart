import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../local/reply_metrics.dart';
import '../../services/local/heuristic_engine.dart';
import '../../widgets/presence/reply_probability_badge.dart';

class HeuristicState {
  final Map<String, double> scores;

  const HeuristicState({this.scores = const {}});

  HeuristicState copyWith({Map<String, double>? scores}) {
    return HeuristicState(scores: scores ?? this.scores);
  }
}

class HeuristicNotifier extends Notifier<HeuristicState> {
  @override
  HeuristicState build() {
    return const HeuristicState();
  }

  void updateScore({
    required String contactId,
    required ReplyMetrics metrics,
    required String presenceStatus,
    DateTime? lastMessageSentAt,
  }) {
    final score = HeuristicEngine.calculateReplyProbability(
      metrics: metrics,
      presenceStatus: presenceStatus,
      lastMessageSentAt: lastMessageSentAt,
    );
    state = state.copyWith(
      scores: {...state.scores, contactId: score},
    );
  }

  ReplyProbability getProbability(String contactId) {
    final score = state.scores[contactId] ?? 0.5;
    if (score >= 0.66) return ReplyProbability.likely;
    if (score >= 0.33) return ReplyProbability.may;
    return ReplyProbability.unlikely;
  }
}

final heuristicProvider =
    NotifierProvider<HeuristicNotifier, HeuristicState>(() {
  return HeuristicNotifier();
});
