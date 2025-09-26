// Programa   : DPPROVFACDIGITALGET
// Fecha/Hora : 25/09/2025 02:57:06
// Propósito  : Obtiene los datos según las definiciones
// Creado Por : Juan Navas
// Llamado por:
// Aplicación :
// Tabla      :

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cMemo,cParam,lGenPrg)
  LOCAL aLines:={},nAt,cWhere,aParam:={}
  LOCAL nLin,nCol,I,uData,cLine:="",nLen,cType,cVar,aFields:={},nLen:=0,nAt,cDescri:=""
  LOCAL aCode:={},aView:={}

  DEFAULT lGenPrg:=.T.

  IF cMemo=NIL

   cWhere:="PDF_RIF"   +GetWhere("=","J-40148330-5")+" AND "+;
           "PDF_TIPDOC"+GetWhere("=","FAC"         )+" AND "+;
           "PDF_REFERE"+GetWhere("=",""            )

   cMemo  :=SQLGET("DPPROVFACDIGITAL","PDF_TEXTO,PDF_FILTXT,PDF_PARAM",cWhere)
   cParam :=oDp:aRow[3]

   // cMemo  :=memoread("C:\dpsgev51\ia_documentos\FACTURA_WOW_INTERNET.txt")
   cMemo  :=memoread("C:\dpsgev51\ia_documentos\factura_novus.txt")


  ENDIF

  IF Empty(cParam)
     cParam :=SQLGET("DPPROVFACDIGITAL","PDF_PARAM",cWhere)
  ENDIF

  cMemo  :=STRTRAN(cMemo,CRLF,CHR(10))

  aLines :=_VECTOR(cMemo,CHR(10))
  cLine  :=""

  IF lGenPrg

    AADD(aCode,[/]+[/ COPILOT Crear un nuevo Programa para leer documento digital desde este ejemplo ])
    AADD(aCode,[/]+[/ Programa Creado automáticamente por AdaptaPro])
    AADD(aCode,[/]+[/ Funciones DpXbase https://github.com/AdaptaProERP/kernel_source/blob/main/lib32.prg ])
    AADD(aCode,[])
    AADD(aCode,[#INCLUDE "DPXBASE.CH"])
    AADD(aCode,[])
    AADD(aCode,[PROCE MAIN(cMemo,lView) ])
    AADD(aCode,[ LOCAL aLines:={},aView:={} ])
    AADD(aCode,[ ])
    AADD(aCode,[ /]+[/ Visualizar los Datos ])
    AADD(aCode,[ ])
    AADD(aCode,[ DEFAULT lView:=.F. ])
    AADD(aCode,[ ])

    AADD(aCode,[ IF cMemo=NIL ])

    FOR I=1 TO LEN(aLines)-1

       cLine:=IF(I=1,[ cMemo:=],SPACE(08))+;
              "["+STRTRAN(aLines[I],CHR(10),"")+"]+CRLF+;"
       AADD(aCode,cLine)

    NEXT I

    AADD(aCode," [] /"+"/ Fin del Memo" )

    AADD(aCode,[ ENDIF ])
    AADD(aCode,[ /]+[/ Lectura de Contenido])

    AADD(aCode,[ cMemo   :=STRTRAN(cMemo,CRLF,CHR(10))])
    AADD(aCode,[ aLines  :=_VECTOR(cMemo,CHR(10))])

  ENDIF

  // Valores Vacios
  aFields:=EJECUTAR("DPPROVFACDIGITALDAT","")

  FOR I=1 TO LEN(aFields)

    cVar  :=STRTRAN(aFields[I,1],"@","") // Sin Marcado de Señas
    cType :=aFields[I,10]
    uData :=CTOO("",cType)
    oDocDig:Set(cVar,uData) // Valor Vacio

    IF lGenPrg

      cVar:=PADR(cVar,10)

      IF cType="D"
        AADD(aCode,SPACE(01)+[oDocDig:]+cVar+[:=CTOD("")]+SPACE(13)+[/]+[/]+aFields[I,2])
      ELSE
        AADD(aCode,SPACE(01)+[oDocDig:]+cVar+[:=]+GetWhere("",uData)+SPACE(20)+[/]+[/]+aFields[I,2])
      ENDIF

    ENDIF

  NEXT I

  // Coordenadas definidas por el Usuario

  aParam :=_VECTOR(cParam,CHR(10))
  AEVAL(aParam,{|a,n| aParam[n]:=_VECTOR(a,CHR(9))})

  AEVAL(aParam,{|a,n| aParam[n]:={a[1],a[2],a[3],a[4],a[5],a[6],a[7],a[8]}})

  IF lGenPrg
    AADD(aCode,SPACE(01)+[/]+[*])
    AADD(aCode,SPACE(01)+[Lectura de Datos ])
    AADD(aCode,SPACE(01)+[*]+[/])
  ENDIF

  FOR I=1 TO LEN(aParam)

      nAt    :=ASCAN(aFields,{|a,n| ALLTRIM(a[1])==ALLTRIM(aParam[I,1])})
      cDescri:=aFields[nAt,2]
      cVar   :=STRTRAN(aParam[I,1],"@","") // Sin Marcado de Señas
      nLin   :=CTOO(aParam[I,4],"N")
      nCol   :=CTOO(aParam[I,5],"N")
      nLen   :=CTOO(aParam[I,2],"N")
      cType  :=aParam[I,7]
      cLine  :=aLines[nLin]

      uData  :=SUBS(cLine,nCol,nLen)

      IF !cType="C"
        uData:=CTOO(uData,cType)
      ENDIF

      oDocDig:Set(cVar,uData)

      IF lGenPrg

        cVar :=PADR(cVar,10)
        cLine:=SPACE(1)+[oDocDig:]+cVar+":=SUBS(aLines["+LSTR(nLin)+"],"+LSTR(nCol)+","+LSTR(nLen)+")    /"+"/"+cDescri

        IF cType="N" .OR. cType="D"
          cLine:=SPACE(1)+[oDocDig:]+cVar+":=CTOO(SUBS(aLines["+LSTR(nLin)+"],"+LSTR(nCol)+","+LSTR(nLen)+[,"]+cType+[")) /]+[/]+cDescri
        ENDIF
        
        AADD(aCode,cLine)

        AADD(aView,[  AADD(aView,{cVar,oDocDig:]+cVar+[,"]+cDescri+["})  /]+[/]+cDescri)

      ENDIF

  NEXT I

  cMemo:=""

  IF lGenPrg

    AADD(aCode,[ ])
    AADD(aCode,[ IF lView ])
    AEVAL(aView,{|a,n| AADD(aCode,a)})
    AADD(aCode,[  ViewArray(aView) ])
    AADD(aCode,[ ENDIF ])
    AADD(aCode,[ ])

    AADD(aCode,[RETURN NIL])

    AEVAL(aCode,{|a,n| cMemo:=cMemo+IF(Empty(cMemo),"",CRLF)+a})

  ENDIF

RETURN cMemo
// EOF
