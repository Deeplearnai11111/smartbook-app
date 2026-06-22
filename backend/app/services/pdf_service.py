from typing import Optional
import pypdf
import pdfplumber
from io import BytesIO

class PDFService:
    """Service for handling PDF operations."""
    
    @staticmethod
    def extract_text_from_pdf(file_path: str) -> Optional[str]:
        """
        Extract text content from a PDF file.
        
        Args:
            file_path: Path to the PDF file
        
        Returns:
            Extracted text content or None if extraction fails
        """
        try:
            text = ""
            
            # Try using pdfplumber first (better text extraction)
            try:
                with pdfplumber.open(file_path) as pdf:
                    for page in pdf.pages:
                        text += page.extract_text() + "\n"
            except:
                # Fallback to pypdf
                with open(file_path, 'rb') as file:
                    pdf_reader = pypdf.PdfReader(file)
                    for page in pdf_reader.pages:
                        text += page.extract_text() + "\n"
            
            return text
            
        except Exception as e:
            print(f"Error extracting text from PDF: {e}")
            return None
    
    @staticmethod
    def get_page_count(file_path: str) -> Optional[int]:
        """
        Get the number of pages in a PDF file.
        
        Args:
            file_path: Path to the PDF file
        
        Returns:
            Number of pages or None if reading fails
        """
        try:
            with open(file_path, 'rb') as file:
                pdf_reader = pypdf.PdfReader(file)
                return len(pdf_reader.pages)
        except Exception as e:
            print(f"Error getting page count: {e}")
            return None
    
    @staticmethod
    def extract_page_text(file_path: str, page_number: int) -> Optional[str]:
        """
        Extract text from a specific page of a PDF file.
        
        Args:
            file_path: Path to the PDF file
            page_number: Page number (0-indexed)
        
        Returns:
            Extracted text or None if extraction fails
        """
        try:
            with open(file_path, 'rb') as file:
                pdf_reader = pypdf.PdfReader(file)
                if page_number < len(pdf_reader.pages):
                    page = pdf_reader.pages[page_number]
                    return page.extract_text()
            return None
        except Exception as e:
            print(f"Error extracting page text: {e}")
            return None
    
    @staticmethod
    def validate_pdf(file_path: str) -> bool:
        """
        Validate if a file is a valid PDF.
        
        Args:
            file_path: Path to the file
        
        Returns:
            True if valid PDF, False otherwise
        """
        try:
            with open(file_path, 'rb') as file:
                pdf_reader = pypdf.PdfReader(file)
                # Try to read first page to validate
                if len(pdf_reader.pages) > 0:
                    pdf_reader.pages[0].extract_text()
                return True
        except:
            return False
