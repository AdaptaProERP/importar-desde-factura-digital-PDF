// Programa   : FACDIGITALPDFREAD
// Fecha/Hora : 15/04/2025 19:00:51
// Propósito  : Lectura de factura digital
// Creado Por : Juan Navas
// Llamado por:
// Aplicación :
// Tabla      :

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cDir,cMask,dDesde,dHasta)
  LOCAL aFiles:={},I,cFilePdf,cCmd:="",cBat,cFileTxt,cMemo,nAt,cRifId,aLines:={},cTipDoc,cNumero,cLine1
  LOCAL cRifPro:="",cTipDoc:="",cControl:="",cProvee:="",cCliente:="",dFecha
  LOCAL aLine  :={}

  DEFAULT cDir :=oDp:cBin+"factura_pdf\",;
          cMask:="*fact*.pdf"


  AADD(aLines,{"Tasa BCV US$:",0})
  AADD(aLines,{"Subtotal Bs.:",0})

  aFiles:=DIRECTORY(cDir+cMask)

  FOR I=1 TO LEN(aFiles) 

     cFilePdf:=cDir+aFiles[I,1]
     cFileTxt:=cDir+cFileNoExt(aFiles[I,1])+".txt"
     ferase(cFileTxt)
     cCmd    :=oDp:cBin+"bin\pdftotext.exe -layout "+cFilePdf
     cBat    :="readpdf.bat"
     dpwrite(cBat,cCmd)

     WaitRun(cBat,0)

     cMemo   :=memoread(cFileTxt)
     nAt     :=RAT("RIF",cMemo)
     cRifId  :=SUBS(cMemo,nAt+4,12)
     cRifId  :=STRTRAN(cRifId,"-","")
     cRifId  :=STRTRAN(cRifId,",","")
     cRifPro :=""

     IF "Imprenta NOVUS DESARROLLO"$cMemo
        cProvee:="Imprenta NOVUS DESARROLLO"
     ENDIF

     nAt     :=RAT("Cliente",cMemo)
     dFecha  :=CTOD("")

     IF nAt>0
        cCliente:=SUBS(cMemo,nAt+9,200)
        nAt     :=AT("Fecha",cCliente)
        dFecha  :=SUBS(cCliente,nAt,100)
        dFecha  :=ALLTRIM(STRTRAN(dFecha,"Fecha de Emisión:",""))
        dFecha  :=CTOD(dFecha)
        cCliente:=LEFT(cCliente,nAt-1)
     ENDIF


     AADD(aFiles[I],cCliente)
     AADD(aFiles[I],cRifId  ) // 6to elemento // imprenta Digital
     AADD(aFiles[I],dFecha  ) // 6to elemento // imprenta Digital
     AADD(aFiles[I],cProvee )

     cMemo  :=STRTRAN(cMemo,CRLF,CHR(10))
     aLines :=_VECTOR(cMemo,CHR(10))
     cLine1 :=ALLTRIM(aLines[1])
     nAt    :=RAT(" ",cLine1)
     cNumero:=RIGHT(cLine1,8)
     cLine1 :=ALLTRIM(STRTRAN(cLine1,cNumero,""))
     nAt    :=RAT(" ",cLine1)
     cTipDoc:=ALLTRIM(SUBS(cLine1,nAt,LEN(cLine1)))

     IF "Factura:"$cMemo
        cTipDoc:="FAC"
     ENDIF

     cNumero :=SUBS(cMemo,336,10)
     cControl:=SUBS(cMemo,110,11)

     aFiles[I,3]:=cTipDoc
     aFiles[I,4]:=cNumero  // imprenta Digital
     aFiles[I,5]:=cControl // Control

     nAt        :=ASCAN(aLines,{|a,n| "RIF:"$a})

     IF nAt>0
        cRifPro:=aLines[nAt]
        cRifPro:=ALLTRIM(STRTRAN(cRifPro,"RIF:"))
     ENDIF

     cRifPro:=STRTRAN(cRifPro,",","")
 
     aFiles[I,2]:=cRifPro

  NEXT I

//  ViewArray(aFiles)

RETURN aFiles
//
