from sqlalchemy.orm import Session
from app.models.quiz import Quiz, Question, Answer, QuizResult
from app.schemas.quiz_schema import AnswerSubmit, QuizResultResponse

class QuizService:
    def __init__(self, db: Session):
        self.db = db
    
    def calculate_quiz_result(
        self,
        quiz_id: int,
        student_id: int,
        answers: list[AnswerSubmit],
        time_taken: int
    ) -> QuizResultResponse:
        """Calculate quiz result from student answers."""
        # Get quiz
        quiz = self.db.query(Quiz).filter(Quiz.id == quiz_id).first()
        if not quiz:
            raise ValueError("Quiz not found")
        
        # Get all questions for this quiz
        questions = self.db.query(Question).filter(Question.quiz_id == quiz_id).all()
        question_dict = {q.id: q for q in questions}
        
        # Calculate results
        correct_count = 0
        wrong_count = 0
        unattempted = 0
        total_marks = sum([q.marks for q in questions])
        obtained_marks = 0
        
        # Create quiz result record
        quiz_result = QuizResult(
            quiz_id=quiz_id,
            student_id=student_id,
            total_questions=len(questions),
            total_marks=total_marks,
            time_taken=time_taken
        )
        
        self.db.add(quiz_result)
        self.db.flush()
        
        # Process each answer
        for answer_submit in answers:
            question = question_dict.get(answer_submit.question_id)
            if not question:
                continue
            
            is_correct = answer_submit.student_answer == question.correct_answer
            marks_obtained = question.marks if is_correct else 0
            
            if is_correct:
                correct_count += 1
                obtained_marks += question.marks
            elif answer_submit.student_answer:
                wrong_count += 1
                # Apply negative marking if enabled
                if quiz.negative_marking:
                    obtained_marks -= int(question.marks * quiz.negative_mark_value)
            else:
                unattempted += 1
            
            # Create answer record
            answer = Answer(
                result_id=quiz_result.id,
                question_id=question.id,
                student_answer=answer_submit.student_answer,
                is_correct=is_correct,
                marks_obtained=marks_obtained
            )
            self.db.add(answer)
        
        # Update quiz result
        quiz_result.correct_answers = correct_count
        quiz_result.wrong_answers = wrong_count
        quiz_result.unattempted = unattempted
        quiz_result.obtained_marks = obtained_marks
        quiz_result.percentage = int((obtained_marks / total_marks * 100)) if total_marks > 0 else 0
        quiz_result.status = "pass" if quiz_result.percentage >= quiz.passing_score else "fail"
        
        self.db.commit()
        self.db.refresh(quiz_result)
        
        return QuizResultResponse.model_validate(quiz_result)
