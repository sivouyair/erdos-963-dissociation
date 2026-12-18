from pathlib import Path
import typst,fitz
from tempfile import TemporaryDirectory
import os
os.chdir(Path(__file__).parent)
parts=[('AE','Sintesis.typ','Síntesis y alcance',4),('S','T/S/Nota_S.typ','Trece puntos y reducción a 32 impares',10),('T','T/Nota_T.typ','La cota de 55 positivos',11),('U','U/Nota_U.typ','La cota de 65 impares, corregida',9),('V','V/Nota_V.typ','La cota de 135 impares, corregida',14)]
def build():
 out=fitz.open();toc=[]
 for n,file,title,count in parts:
    with fitz.open(stream=typst.compile(file),filetype="pdf") as doc:
        print(n,len(doc),[len(p.get_text()) for p in doc],flush=True)
        first=out.page_count+1
        toc.append([1,n+'   '+title,first])
        for i,p in enumerate(doc):
            head=next((x.strip()for x in p.get_text().splitlines()if x.strip().startswith(str(i+1)+'. ')),str(i+1))
            toc.append([2,head[:90],first+i])
        out.insert_pdf(doc)
        assert len(doc)==count,(file,len(doc))
 out.set_toc(toc)
 out.set_metadata({'title':'Nueve elementos disociados entre 512 reales distintos · Edición AE','author':'Proyecto NoelSilva · Investigación asistida por IA','subject':'Borrador público v0.5.0 para revisión del caso finito de Erdős 963'})
 out.save('Erdos963_AE.pdf',garbage=4,deflate=True)
if __name__=='__main__':build()
