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
  final Map<int, String> _answers = {};
  int? _score;

  Future<void> _submit() async {
    var score = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].options.first) score++;
    }
    if (score / _questions.length >= 0.7) {
      await ProgressService.setTopicStatus(
        widget.topicId,
        ProgressService.completed,
      );
    }
    if (mounted) setState(() => _score = score);
  }

  @override
  Widget build(BuildContext context) {
    final score = _score;
    final passed = score != null && score / _questions.length >= 0.7;
    final theme = Theme.of(context);
    final semanticColors = AppSemanticColors.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          Text(
            'Answer each question, then review your results.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          if (score != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Row(
                  children: [
                    AppListIcon(
                      icon: passed
                          ? Icons.check_circle_outline_rounded
                          : Icons.replay_rounded,
                    ),
                    const SizedBox(width: AppSpacing.medium),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Score: $score of ${_questions.length}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xsmall),
                          Text(
                            passed
                                ? 'Passed. Topic completed.'
                                : 'Review your answers and try again.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
                          _answers[i] == _questions[i].options.first
                              ? Icons.check_circle_outline_rounded
                              : Icons.info_outline_rounded,
                          color: _answers[i] == _questions[i].options.first
                              ? semanticColors.success
                              : theme.colorScheme.error,
                        ),
                        title: Text(
                          'Answer: ${_questions[i].options.first}\n${_questions[i].explanation}',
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
              child: Text(passed ? 'Done' : 'Try again'),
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
    final isCorrect = option == _questions[questionIndex].options.first;
    final feedbackColor = score == null
        ? colors.primary
        : isCorrect
        ? semanticColors.success
        : isSelected
        ? colors.error
        : colors.outlineVariant;
    final icon = score == null
        ? isSelected
              ? Icons.radio_button_checked_rounded
              : Icons.radio_button_unchecked_rounded
        : isCorrect
        ? Icons.check_circle_outline_rounded
        : isSelected
        ? Icons.cancel_outlined
        : Icons.radio_button_unchecked_rounded;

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
          leading: Icon(icon, color: feedbackColor),
          title: Text(option),
        ),
      ),
    );
  }
}
