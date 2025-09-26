// Programa   : FACDIGITALPDFREAD
// Fecha/Hora : 15/04/2025 19:00:51
// Propósito  : Lectura de factura digital
// Creado Por : Juan Navas
// Llamado por:
// Aplicación :
// Tabla      :

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cDir,cMask,dDesde,dHasta,dFchDec)
  LOCAL aFiles:={},I,cFilePdf,cCmd:="",cBat,cFileTxt,cMemo,nAt,cRifId,aLines:={},cTipDoc,cNumero,cLine1
  LOCAL cRifPro:="",cTipDoc:="",cControl:="",cProvee:="",cCliente:="",dFecha
  LOCAL U,aFields:={},cValue,cWhere,oTable,uValue,cType,cRifD:="",cProvD:=""
  LOCAL aData:={},cParam:=""

  DEFAULT cDir :=oDp:cBin+"ia_documentos\",;
          cMask:="*.pdf"

  IF Empty(oDp:aProvFacDig) .OR. .T.
     oDp:aProvFacDig:=ASQL("SELECT PDF_RIF,PDF_NOMBRE,PDF_PARAM FROM DPPROVFACDIGITAL")
  ENDIF

// ViewArray(oDp:aProvFacDig)

  AEVAL(oDp:aProvFacDig,{|a,n| oDp:aProvFacDig[n,1]:=ALLTRIM(a[1])})

  aFiles:=DIRECTORY(cDir+cMask)

  FOR I=1 TO LEN(aFiles) 

     cFilePdf:=cDir+aFiles[I,1]
     cFileTxt:=cDir+cFileNoExt(aFiles[I,1])+".txt"
     ferase(cFileTxt)

     cCmd    :=oDp:cBin+[bin\pdftotext.exe -table "]+cFilePdf+["]
     cBat    :="readpdf.bat"

//? CLPCOPY(cCmd),"cCmd"

     dpwrite(cBat,cCmd)

     WaitRun(cBat,0)

     oDocDig:cTipDoc :=""
     oDocDig:cNumero :=""
     oDocDig:cControl:=""
     oDocDig:cNombreP:="" // nombre del Proveedor

     oDocDig:TIPDOC :=""
     oDocDig:RIFC   :=""
     oDocDig:NUMERO :=""
     oDocDig:NOMBREC:=""
     oDocDig:FECHA  :=CTOD("")
     oDocDig:FCHVEN :=CTOD("")

     cMemo   :=Memoread(cFileTxt)
     cMemo   :=STRTRAN(cMemo,CRLF,CHR(10))
// ? CLPCOPY(cMemo)

     nAt     :=ASCAN(oDp:aProvFacDig,{|a,n| AT(a[1],cMemo)>0})

     IF nAt>0

        cRifD :=oDp:aProvFacDig[nAt,1]  // Proveedor
        cProvD:=oDp:aProvFacDig[nAt,2]  // Proveedor
        cParam:=oDp:aProvFacDig[nAt,3]

        EJECUTAR("DPPROVFACDIGITALGET",cMemo,cParam,.F.)

     ELSE

       // Buscamos el Proveedor
       IF Empty(cMemo)
          oDocDig:NOMBREC:="NO LEGIBLE"
       ENDIF

       nAt:=AT("SNAT/2024/000102",cMemo)

       IF nAt=0
         nAt  :=AT("SNAT",cMemo)
       ENDIF

       IF nAt>0
         cProvD:=SUBS(cMemo,nAt,LEN(cMemo))
       ENDIF

//? nAt,"UBICACION SENIAT"

     ENDIF

     cFilePdf:=cFileNoPath(cFilePdf)

     AADD(aData,{oDocDig:TIPDOC,oDocDig:RIFC,oDocDig:NUMERO,oDocDig:NOMBREC,oDocDig:FECHA,oDocDig:FCHVEN,cRifD,cProvD,cFilePdf,LEN(cMemo),LEN(cMemo)>1})

   NEXT I

ViewArray(aData)

RETURN aFiles
//
/*
 oDocDig:RIFP      :=''                    //RIF del Proveedor
 oDocDig:RIFC      :=''                    //RIF del Cliente
 oDocDig:NOMBREC   :=''                    //Nombre del Cliente
 oDocDig:NOMRIFP   :=''                    //Nombre y RIF Proveedor Concatenado
 oDocDig:NOMBREP   :=''                    //Nombre del Proveedor
 oDocDig:FECHA     :=CTOD("")             //Fecha Emisión
 oDocDig:FCHVEN    :=CTOD("")             //Fecha Vencimiento
 oDocDig:NUMERO    :=''                    //Número
 oDocDig:CONTROL   :=''                    //Control Fiscal
 oDocDig:INIITEM   :=0                    //Inicio del Cuerpo <Body>
 oDocDig:CODIGO    :=''                    //Código
 oDocDig:DESCRI    :=''                    //Descripción
 oDocDig:CANT      :=0                    //Cantidad
 oDocDig:PRECIO    :=0                    //Precio
 oDocDig:TOTAL     :=0                    //Total
 oDocDig:INITOT    :=0                    //Inicio Area de Totales
 oDocDig:EXENTO    :=0                    //Exento
 oDocDig:IVARD     :=0                    //IVA 8%
 oDocDig:IVAGN     :=0                    //IVA 16%
 oDocDig:IVAS1     :=0                    //IVA 15%
 oDocDig:NETOBS    :=0                    //Neto Bs
 oDocDig:NETOUSD   :=0                    //Neto en Divisas
 oDocDig:DIVISA    :=0                    //Valor del Dolar
 oDocDig:IGTF      :=0                    //Monto del IGTF
*/
