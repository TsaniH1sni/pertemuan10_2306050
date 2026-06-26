import sys
import subprocess
try:
    import fitz
except ImportError:
    subprocess.check_call([sys.executable, '-m', 'pip', 'install', 'PyMuPDF', 'Pillow'])
    import fitz

import io
from PIL import Image

def extract_images():
    pdf_file = fitz.open("1782399431Modul-13-Praktikum-Mobile.pdf")
    count = 0
    for page_index in range(len(pdf_file)):
        page = pdf_file[page_index]
        for image_index, img in enumerate(page.get_images(), start=1):
            xref = img[0]
            base_image = pdf_file.extract_image(xref)
            image_bytes = base_image["image"]
            image_ext = base_image["ext"]
            image = Image.open(io.BytesIO(image_bytes))
            image.save(f"image_{page_index+1}_{image_index}.{image_ext}")
            count += 1
            print(f"Extracted image_{page_index+1}_{image_index}.{image_ext}")
    print(f"Total extracted: {count}")

extract_images()
