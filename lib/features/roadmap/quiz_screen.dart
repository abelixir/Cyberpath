import 'package:flutter/material.dart';

import '../../core/data/quiz_questions.dart';
import '../../core/services/progress_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_spacing.dart';
import '../../shared/widgets/app_ui_components.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.topicId});

  final String topicId;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<QuizQuestion> _questions = quizQuestions[widget.topicId]!;
  late final List<List<String>> _options = [
    for (final q in _questions) [...q.options]..shuffle(),
  ];
  final ScrollController _scrollController = ScrollController();
  final Map<int, String> _answers = {};
  int? _score;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    var score = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctAnswer) score++;
    }
    if (score / _questions.length >= 0.7) {
      await ProgressService.setTopicStatus(
        widget.topicId,
        ProgressService.completed,
      );
    }
    if (!mounted) return;
    setState(() => _score = score);
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final score = _score;
    final passed = score != null && score / _questions.length >= 0.7;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semanticColors = AppSemanticColors.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          Text(
            score == null
                ? 'Answer each question, then review your results.'
                : passed
                ? 'Review the explanations below before returning to your topic.'
                : 'Review your answers below, then try the quiz again.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          if (score != null)
            Card(
              color: passed ? colors.primaryContainer : null,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: passed
                            ? colors.primary
                            : colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        passed ? Icons.check_rounded : Icons.replay_outlined,
                        color: passed ? colors.onPrimary : colors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.medium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            passed ? 'Quiz passed' : 'Quiz results',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: passed ? colors.onPrimaryContainer : null,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xsmall),
                          Text(
                            'Score: $score of ${_questions.length}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: passed
                                  ? colors.onPrimaryContainer.withValues(
                                      alpha: 0.8,
                                    )
                                  : colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.medium),
                          if (passed)
                            const StatusChip(
                              status: AppStatus.completed,
                              label: 'Topic marked completed',
                            )
                          else
                            Text(
                              'Review the correct answers and explanations '
                              'to strengthen your understanding.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (score != null) ...[
            const SizedBox(height: AppSpacing.medium),
            const SectionHeader(title: 'Answer review'),
          ],
          for (var i = 0; i < _questions.length; i++) ...[
            const SizedBox(height: AppSpacing.small),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.small),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text(
                        'Question ${i + 1} of ${_questions.length}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.small),
                        child: Text(
                          _questions[i].question,
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                    ),
                    for (final option in _options[i])
                      _buildOption(context, i, option, score),
                    if (score != null) ...[
                      const SizedBox(height: AppSpacing.small),
                      ListTile(
                        leading: Icon(
                          _answers[i] == _questions[i].correctAnswer
                              ? Icons.check_circle
                              : Icons.info_outline,
                          size: 20,
                          color: _answers[i] == _questions[i].correctAnswer
                              ? semanticColors.success
                              : theme.colorScheme.error,
                        ),
                        title: Text(
                          'Answer: ${_questions[i].correctAnswer}\n${_questions[i].explanation}',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.medium),
          if (score == null)
            FilledButton(
              onPressed: _answers.length == _questions.length ? _submit : null,
              child: const Text('Submit'),
            )
          else
            FilledButton(
              onPressed: () => passed
                  ? Navigator.pop(context)
                  : setState(() {
                      _answers.clear();
                      _score = null;
                    }),
              child: Text(passed ? 'Back to Topic' : 'Try again'),
            ),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    int questionIndex,
    String option,
    int? score,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semanticColors = AppSemanticColors.of(context);
    final isSelected = _answers[questionIndex] == option;
    final isCorrect = option == _questions[questionIndex].correctAnswer;
    final feedbackColor = score == null
        ? colors.primary
        : isCorrect
        ? semanticColors.success
        : isSelected
        ? colors.error
        : colors.outlineVariant;
    final icon = score == null
        ? isSelected
              ? Icons.radio_button_checked
              : Icons.circle_outlined
        : isCorrect
        ? Icons.check_circle
        : isSelected
        ? Icons.cancel_outlined
        : Icons.circle_outlined;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xsmall,
      ),
      color: score == null && isSelected
          ? colors.primary.withValues(alpha: 0.08)
          : score != null && (isCorrect || isSelected)
          ? feedbackColor.withValues(alpha: 0.08)
          : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: score == null && !isSelected
              ? colors.outlineVariant
              : feedbackColor,
          width: isSelected || score != null && isCorrect ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: score == null
            ? () => setState(() => _answers[questionIndex] = option)
            : null,
        child: ListTile(
          leading: Icon(icon, color: feedbackColor, size: 20),
          title: Text(option),
        ),
      ),
    );
  }
}
