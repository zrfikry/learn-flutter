import 'package:flutter/material.dart';

class QuestionsSummaryItem extends StatelessWidget {
  const QuestionsSummaryItem({super.key, required this.data});

  final Map<String, Object> data;

  @override
  Widget build(BuildContext context) {
    final bool isCorrect = (data['is_correct'] as bool) == true;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        spacing: 16.0,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 4.0),
            width: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: isCorrect ? Colors.lightBlue : Colors.pinkAccent,
            ),
            child: Text(
              ((data['question_index'] as int) + 1).toString(),
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['question'] as String,
                  style: TextStyle(
                    color: Color.fromARGB(255, 201, 153, 251),
                    fontSize: 16,
                  ),
                ),
                Text(
                  'Your answer: ${data['user_answer']}',
                  style: TextStyle(color: Colors.pink.shade200),
                ),
                Text(
                  'Correct answer: ${data['correct_answer']}',
                  style: TextStyle(color: Colors.lightBlue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
