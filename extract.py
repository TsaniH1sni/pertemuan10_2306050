import sys
try:
    import PyPDF2
except ImportError:
    import subprocess
    subprocess.check_call([sys.executable, '-m', 'pip', 'install', 'PyPDF2'])
    import PyPDF2

def extract_pdf():
    pdf_path = "1782399431Modul-13-Praktikum-Mobile.pdf"
    with open(pdf_path, 'rb') as file:
        reader = PyPDF2.PdfReader(file)
        text = ""
        for page in reader.pages:
            text += page.extract_text() + "\n"
        
    with open("pdf_content.txt", "w", encoding="utf-8") as out:
        out.write(text)
        print("Text extracted successfully.")

extract_pdf()
