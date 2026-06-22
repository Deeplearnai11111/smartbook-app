from typing import List, Dict, Any
from openai import OpenAI
from app.core.config import settings
import json

class AIQuizService:
    def __init__(self):
        self.client = OpenAI(api_key=settings.OPENAI_API_KEY)
    
    def generate_quiz_from_pdf(
        self,
        pdf_content: str,
        chapter_name: str,
        question_count: int = 10,
        difficulty: str = "medium",
        question_types: List[str] = None
    ) -> Dict[str, Any]:
        """
        Generate quiz questions from PDF content using AI.
        
        Args:
            pdf_content: Extracted text content from PDF
            chapter_name: Name of the chapter
            question_count: Number of questions to generate
            difficulty: Difficulty level (easy, medium, hard)
            question_types: Types of questions to generate
        
        Returns:
            Dictionary containing generated questions
        """
        if question_types is None:
            question_types = ["multiple_choice", "true_false", "fill_in_blank"]
        
        prompt = self._build_quiz_prompt(
            pdf_content=pdf_content,
            chapter_name=chapter_name,
            question_count=question_count,
            difficulty=difficulty,
            question_types=question_types
        )
        
        try:
            response = self.client.chat.completions.create(
                model="gpt-4",
                messages=[
                    {
                        "role": "system",
                        "content": "You are an expert educational content creator. Generate quiz questions based on the provided content."
                    },
                    {
                        "role": "user",
                        "content": prompt
                    }
                ],
                temperature=0.7,
                max_tokens=2000
            )
            
            quiz_content = response.choices[0].message.content
            questions = self._parse_quiz_response(quiz_content)
            
            return {
                "success": True,
                "questions": questions,
                "total_questions": len(questions)
            }
            
        except Exception as e:
            return {
                "success": False,
                "error": str(e),
                "questions": []
            }
    
    def _build_quiz_prompt(
        self,
        pdf_content: str,
        chapter_name: str,
        question_count: int,
        difficulty: str,
        question_types: List[str]
    ) -> str:
        """Build the prompt for AI quiz generation."""
        
        prompt = f"""
Generate {question_count} quiz questions for the chapter "{chapter_name}" based on the following content:

{pdf_content[:3000]}

Requirements:
- Difficulty level: {difficulty}
- Question types: {', '.join(question_types)}
- Include a mix of different question types
- Provide clear and concise questions
- Include correct answers for each question
- For multiple choice questions, provide 4 options (A, B, C, D)
- For true/false questions, indicate the correct answer
- For fill in the blank questions, provide the correct answer

Format the response as JSON with the following structure:
{{
    "questions": [
        {{
            "question_text": "Question text here",
            "question_type": "multiple_choice|true_false|fill_in_blank",
            "options": ["Option A", "Option B", "Option C", "Option D"],
            "correct_answer": "Correct answer",
            "explanation": "Brief explanation of the answer",
            "marks": 1
        }}
    ]
}}
"""
        return prompt
    
    def _parse_quiz_response(self, response: str) -> List[Dict[str, Any]]:
        """Parse the AI response into structured questions."""
        try:
            # Try to extract JSON from response
            start_idx = response.find('{')
            end_idx = response.rfind('}') + 1
            
            if start_idx != -1 and end_idx != -1:
                json_str = response[start_idx:end_idx]
                data = json.loads(json_str)
                return data.get("questions", [])
            
            return []
            
        except Exception as e:
            print(f"Error parsing quiz response: {e}")
            return []
    
    def generate_explanation(self, question: str, answer: str, context: str) -> str:
        """Generate explanation for a question answer."""
        
        prompt = f"""
Question: {question}
Correct Answer: {answer}
Context: {context[:1000]}

Provide a brief explanation for why this is the correct answer.
"""
        
        try:
            response = self.client.chat.completions.create(
                model="gpt-3.5-turbo",
                messages=[
                    {
                        "role": "system",
                        "content": "You are an expert educator. Provide clear and concise explanations."
                    },
                    {
                        "role": "user",
                        "content": prompt
                    }
                ],
                temperature=0.5,
                max_tokens=300
            )
            
            return response.choices[0].message.content
            
        except Exception as e:
            return "Explanation not available."
