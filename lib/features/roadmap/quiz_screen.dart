import 'package:flutter/material.dart';

import '../../core/data/quiz_questions.dart';
import '../../core/services/progress_service.dart';
import '../../core/utils/app_spacing.dart';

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

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          if (score != null)
            Card(
              child: ListTile(
                title: Text('Score: $score of ${_questions.length}'),
                subtitle: Text(
                  passed ? 'Passed. Topic completed.' : 'Review and try again.',
                ),
              ),
            ),
          for (var i = 0; i < _questions.length; i++)
            Card(
              child: Column(
                children: [
                  ListTile(title: Text('${i + 1}. ${_questions[i].question}')),
                  for (final option in _options[i])
                    ListTile(
                      leading: Icon(
                        _answers[i] == option
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                      ),
                      title: Text(option),
                      onTap: score == null
                          ? () => setState(() => _answers[i] = option)
                          : null,
                    ),
                  if (score != null)
                    ListTile(
                      leading: Icon(
                        _answers[i] == _questions[i].options.first
                            ? Icons.check_circle
                            : Icons.cancel,
                        color: _answers[i] == _questions[i].options.first
                            ? Colors.green
                            : Colors.red,
                      ),
                      title: Text(
                        'Answer: ${_questions[i].options.first}\n${_questions[i].explanation}',
                      ),
                    ),
                ],
              ),
            ),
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
}
