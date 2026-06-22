class QuizModel {
  final int id;
  final int chapterId;
  final String title;
  final String? description;
  final int questionCount;
  final int timeLimit;
  final int passingScore;
  final bool negativeMarking;
  final double negativeMarkValue;
  final String difficulty;
  final bool isActive;
  final int? createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;

  QuizModel({
    required this.id,
    required this.chapterId,
    required this.title,
    this.description,
    required this.questionCount,
    required this.timeLimit,
    required this.passingScore,
    required this.negativeMarking,
    required this.negativeMarkValue,
    required this.difficulty,
    required this.isActive,
    this.createdBy,
    required this.createdAt,
    this.updatedAt,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      chapterId: json['chapter_id'],
      title: json['title'],
      description: json['description'],
      questionCount: json['question_count'],
      timeLimit: json['time_limit'],
      passingScore: json['passing_score'],
      negativeMarking: json['negative_marking'],
      negativeMarkValue: (json['negative_mark_value'] as num).toDouble(),
      difficulty: json['difficulty'],
      isActive: json['is_active'],
      createdBy: json['created_by'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chapter_id': chapterId,
      'title': title,
      'description': description,
      'question_count': questionCount,
      'time_limit': timeLimit,
      'passing_score': passingScore,
      'negative_marking': negativeMarking,
      'negative_mark_value': negativeMarkValue,
      'difficulty': difficulty,
      'is_active': isActive,
      'created_by': createdBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class QuestionModel {
  final int id;
  final int quizId;
  final String questionText;
  final String questionType;
  final String? options;
  final String correctAnswer;
  final String? explanation;
  final int marks;
  final int order;

  QuestionModel({
    required this.id,
    required this.quizId,
    required this.questionText,
    required this.questionType,
    this.options,
    required this.correctAnswer,
    this.explanation,
    required this.marks,
    required this.order,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      quizId: json['quiz_id'],
      questionText: json['question_text'],
      questionType: json['question_type'],
      options: json['options'],
      correctAnswer: json['correct_answer'],
      explanation: json['explanation'],
      marks: json['marks'],
      order: json['order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'question_text': questionText,
      'question_type': questionType,
      'options': options,
      'correct_answer': correctAnswer,
      'explanation': explanation,
      'marks': marks,
      'order': order,
    };
  }
}

class QuizResultModel {
  final int id;
  final int quizId;
  final int studentId;
  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;
  final int unattempted;
  final int totalMarks;
  final int obtainedMarks;
  final int percentage;
  final String status;
  final int timeTaken;
  final DateTime attemptedAt;

  QuizResultModel({
    required this.id,
    required this.quizId,
    required this.studentId,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.unattempted,
    required this.totalMarks,
    required this.obtainedMarks,
    required this.percentage,
    required this.status,
    required this.timeTaken,
    required this.attemptedAt,
  });

  factory QuizResultModel.fromJson(Map<String, dynamic> json) {
    return QuizResultModel(
      id: json['id'],
      quizId: json['quiz_id'],
      studentId: json['student_id'],
      totalQuestions: json['total_questions'],
      correctAnswers: json['correct_answers'],
      wrongAnswers: json['wrong_answers'],
      unattempted: json['unattempted'],
      totalMarks: json['total_marks'],
      obtainedMarks: json['obtained_marks'],
      percentage: json['percentage'],
      status: json['status'],
      timeTaken: json['time_taken'],
      attemptedAt: DateTime.parse(json['attempted_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'student_id': studentId,
      'total_questions': totalQuestions,
      'correct_answers': correctAnswers,
      'wrong_answers': wrongAnswers,
      'unattempted': unattempted,
      'total_marks': totalMarks,
      'obtained_marks': obtainedMarks,
      'percentage': percentage,
      'status': status,
      'time_taken': timeTaken,
      'attempted_at': attemptedAt.toIso8601String(),
    };
  }

  bool get isPassed => status == 'pass';
  String get timeTakenFormatted {
    final minutes = timeTaken ~/ 60;
    final seconds = timeTaken % 60;
    return '${minutes}m ${seconds}s';
  }
}
