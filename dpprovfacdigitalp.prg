// Programa   : DPPROVFACDIGITALP
// Fecha/Hora : 22/09/2025 15:21:43
// Propósito  : Editar la Plantilla para posicionar los campos 
// Creado Por :
// Llamado por:
// Aplicación :
// Tabla      :

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cRif,cTipDoc,cRef,cFilePdf)
   LOCAL cWhere :=""
   LOCAL cMemo  :=""
   LOCAL aFields:={}
   LOCAL aParam :={}
   LOCAL cTitle :="Definir Plantilla para Documentos Digitales en Formato PDF"
   LOCAL oFont,oFontB,oFontC,oMenu,oCol,nAt,I,cMemoP

   IF Type("oDefPdf")="O" .AND. oDefPdf:oWnd:hWnd>0
      RETURN EJECUTAR("BRRUNNEW",oDefPdf,GetScript())
   ENDIF


   DEFAULT cRif   :="J-40148330-5",;
           cTipDoc:="FAC",;
           cRef   :=""

   cWhere:="PDF_RIF"   +GetWhere("=",cRif   )+" AND "+;
           "PDF_TIPDOC"+GetWhere("=",cTipDoc)+" AND "+;
           "PDF_REFERE"+GetWhere("=",cRef   )

   cMemo  :=SQLGET("DPPROVFACDIGITAL","PDF_TEXTO,PDF_FILTXT,PDF_PARAM",cWhere)
   cMemoP :=oDp:aRow[3]

//   cMemo  :=memoread("C:\dpsgev51\ia_documentos\FACTURA_WOW_INTERNET.txt")

   cMemo  :=memoread("C:\dpsgev51\ia_documentos\factura_novus.txt")


   aFields:=EJECUTAR("DPPROVFACDIGITALDAT",cMemoP) 

// ViewArray(aFields)

   

   IF Empty(oDp:hDllRtf) // Carga RTF
      oDp:hDLLRtf := LoadLibrary( "Riched20.dll" )
   ENDIF

   DEFINE FONT oFont  NAME "Tahoma" SIZE 0, -12 
   DEFINE FONT oFontB NAME "Tahoma" SIZE 0, -12 
   DEFINE FONT oFontC NAME "Courier New" SIZE 0, -12 BOLD 

   DpMdi(cTitle,"oDefPdf","SPLITER3.EDT",,oMenu)

   oDefPdf:Windows(0,0,oDp:aCoors[3]-(oDp:oBar:nHeight()+120),oDp:aCoors[4]-10,.T.)  

   oDefPdf:nAltoBrw   :=100+40
   oDefPdf:nAnchoSpl1 :=100 // 262+40
   oDefPdf:cMemo      :=cMemo
   oDefPdf:cIA_MODEL  :=""
   oDefPdf:cIA_BASEURL:=""
   oDefPdf:cIA_TOKEN  :=""
// oDefPdf:cDb        :=cDb
   oDefPdf:cFileTxt   :=""
   oDefPdf:cFileResp  :=oDp:cBin+"ia_lpn\respuesta.txt"
   oDefPdf:cContext   :="" 
   oDefPdf:cSql       :=cMemo
   oDefPdf:nClrText   :=0
   oDefPdf:nClrText1  :=16711935
   oDefPdf:aFields    :=ACLONE(aFields)
   oDefPdf:oEditLbx   :=NIL
   oDefPdf:nLista     :=1
   oDefPdf:cWhere     :=cWhere
   oDefPdf:cRif       :=cRif
   oDefPdf:cTipDoc    :=cTipDoc
   oDefPdf:cRef       :=cRef

   oDefPdf:oBrw:=TXBrowse():New(oDefPdf:oWnd)
   oDefPdf:oBrw:SetArray(aFields, .F. )

   oCol:=oDefPdf:oBrw:aCols[1]   
   oCol:cHeader      :="Campo"
   oCol:nWidth       :=70

   oCol:=oDefPdf:oBrw:aCols[2]   
   oCol:cHeader      :="Descripción"
   oCol:nWidth       :=250

   oCol:=oDefPdf:oBrw:aCols[3]   
   oCol:cHeader      :="Ancho"
   oCol:nWidth       := 40
   oCol:nDataStrAlign:= AL_RIGHT 
   oCol:nHeadStrAlign:= AL_RIGHT 
   oCol:nFootStrAlign:= AL_RIGHT 

   oCol:=oDefPdf:oBrw:aCols[4]   
   oCol:cHeader      :="Contenido"
   oCol:nWidth       :=120

   oCol:=oDefPdf:oBrw:aCols[5]   
   oCol:cHeader      :="Línea"
   oCol:nWidth       :=60
   oCol:nDataStrAlign:= AL_RIGHT 
   oCol:nHeadStrAlign:= AL_RIGHT 
   oCol:nFootStrAlign:= AL_RIGHT 

   oCol:=oDefPdf:oBrw:aCols[6]   
   oCol:cHeader      :="Col."
   oCol:nWidth       :=60
   oCol:nDataStrAlign:= AL_RIGHT 
   oCol:nHeadStrAlign:= AL_RIGHT 
   oCol:nFootStrAlign:= AL_RIGHT 

   oCol:=oDefPdf:oBrw:aCols[7]   
   oCol:cHeader      :="Area"
   oCol:nWidth       :=70

   oCol:=oDefPdf:oBrw:aCols[8]   
   oCol:cHeader      :="Campo"
   oCol:nWidth       :=100

   oCol:=oDefPdf:oBrw:aCols[9]   
   oCol:cHeader      :="Etiqueta"
   oCol:nWidth       :=100

   oCol:=oDefPdf:oBrw:aCols[10]   
   oCol:cHeader      :="Tipo"
   oCol:nWidth       :=40


   oCol:=oDefPdf:oBrw:aCols[11]
   oCol:cHeader      :="Sel"
   oCol:AddBmpFile("BITMAPS\checkverde.bmp")
   oCol:AddBmpFile("BITMAPS\checkrojo.bmp")
   oCol:bBmpData:={|nValor|nValor:=IF(oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt,11],1,2),nValor}
   oCol:bStrData:={||""}

   oDefPdf:oBrw:bClrStd      := {|oBrw,nClrText,aData|oBrw:=oDefPdf:oBrw,aData:=oBrw:aArrayData[oBrw:nArrayAt],;
                                  nClrText:=IF(!Empty(aData[4]),oDefPdf:nClrText1,oDefPdf:nClrText),;
                                 {nClrText,iif( oBrw:nArrayAt%2=0, oDefPdf:nClrPane1, oDefPdf:nClrPane2) } }

   oDefPdf:oBrw:bClrHeader  := {|| { oDp:nLbxClrHeaderText, oDp:nLbxClrHeaderPane}}
   oDefPdf:oBrw:bClrFooter  := {|| { oDp:nLbxClrHeaderText, oDp:nLbxClrHeaderPane}}

   oDefPdf:oBrw:CreateFromCode()
   oDefPdf:oBrw:Move(0,0,.T.)
   oDefPdf:oBrw:SetSize(200+oDefPdf:nAnchoSpl1,355)
   oDefPdf:oBrw:bChange:= { || oDefPdf:MEMOGOTO()}

   oDefPdf:oBrw:bLDblClick:={|oBrw|oDefPdf:RUNCLICK() }

   @ 10,0 RICHEDIT oDefPdf:oMemo VAR oDefPdf:cMemo OF oDefPdf:oWnd HSCROLL  FONT oFontC

   oDefPdf:oMemo:bRClicked:={|x,y,z|oDefPdf:LISTARCAMPOS(x,y,z) }

   oDefPdf:oMemo:Move(0,205+oDefPdf:nAnchoSpl1,.T.)
   oDefPdf:oMemo:SetSize(300,200+oDefPdf:nAltoBrw)

   oDefPdf:SetMsgItem("Lín ",120,{||NIL})
   oDefPdf:SetMsgItem("Col ",120,{||NIL})

   @ 0,0 SPLITTER oDefPdf:oHSplit ;
         HORIZONTAL;
         PREVIOUS CONTROLS oDefPdf:oBrw ;
         HINDS CONTROLS oDefPdf:oMemo;
         TOP MARGIN 40 ;
         BOTTOM MARGIN 40 ;
         SIZE 300, 4  PIXEL ;
         OF oDefPdf:oWnd ;
         _3DLOOK

  oDefPdf:oWnd:oClient := oDefPdf:oHSplit

  oDefPdf:Activate({||oDefPdf:INICIO()})

  oDefPdf:oMemo:bChange:= { || oDefPdf:SetMsgItemText(1,"Lin:"+LSTR(oDefPdf:oMemo:GetRow())),;
                               oDefPdf:SetMsgItemText(2,"Col:"+LSTR(oDefPdf:oMemo:GetCol())) }

RETURN .T.

FUNCTION INICIO()
   LOCAL oCursor,oBar,oFont,oFontB,oBtn,nCol:=0,nLin:=15
   LOCAL nWidth:=oDefPdf:oBrw:nWidth()
   LOCAL nAltoBrw:=150

   /*   
   //  Ubicamos el Area del Primer Objeto o Browse.
   */

   oDefPdf:oBrw:Move(032,0,800,nAltoBrw,.T.)

   oDefPdf:oHSplit:Move(oDefPdf:oBrw:nHeight()+oDefPdf:oBrw:nTop(),0)
   oDefPdf:oMemo:Move(oDefPdf:oBrw:nHeight()+oDefPdf:oBrw:nTop()+5,0,800,400,.T.)

   oDefPdf:oHSplit:AdjLeft()
   oDefPdf:oHSplit:AdjRight()

   oDefPdf:oBrw:GoBottom(.T.)
   oDefPdf:oBrw:Refresh(.T.)

   DEFINE CURSOR oCursor HAND
   DEFINE BUTTONBAR oDefPdf:oBar SIZE 55,65 OF oDefPdf:oWnd 3D CURSOR oCursor 

   DEFINE FONT oFont   NAME "Tahoma"   SIZE 0, -10 BOLD
   DEFINE FONT oFontB  NAME "Tahoma"   SIZE 0, -11 BOLD

   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\XSAVE.BMP";
          TOP PROMPT "Grabar";
          ACTION oDefPdf:FACDIGGRABAR()

   oBtn:cToolTip:="Grabar"

   oDefPdf:oBtnSave:=oBtn


   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          TOP PROMPT "Crear";
          FILENAME "BITMAPS\PRG.BMP",NIL,"BITMAPS\PRG.BMP";
          WHEN .T.;
          ACTION oDefPdf:PLAGENPRG()

   oDefPdf:oBtnGenPrg:=oBtn

   oBtn:cToolTip:="Crear Programa Fuente"

   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          TOP PROMPT "Ejecutar";
          FILENAME "BITMAPS\run.BMP",NIL,"BITMAPS\rung.BMP";
          WHEN .T.;
          ACTION oDefPdf:PLAGENPRG(.T.)

   oDefPdf:oBtnRun:=oBtn

   oBtn:cToolTip:="Ejecutar Programa Fuente Modelo"

   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\FILTRAR.BMP";
          MENU EJECUTAR("BRBTNMENUFILTER",oDefPdf:oBrw,oDefPdf);
          TOP PROMPT "Filtrar"; 
          ACTION  EJECUTAR("BRWSETFILTER",oDefPdf:oBrw)

   oBtn:cToolTip:="Filtrar Registros"


   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\HELP.BMP";
          TOP PROMPT "Ayuda"; 
          ACTION EJECUTAR("WEBADP","plantilla_definicion_coordenadas_facturas_pdf")

   oBtn:cToolTip:="Explicación del funcionamiento de este formulario"


   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\ZOOM.BMP";
          TOP PROMPT "Zoom"; 
          ACTION IF(oDefPdf:oWnd:IsZoomed(),oDefPdf:oWnd:Restore(),oDefPdf:oWnd:Maximize())

   oBtn:cToolTip:="Maximizar"


   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          TOP PROMPT "Configura";
          FILENAME "BITMAPS\CONFIGURA.BMP";
          ACTION MsgMemo("Configura")

   DEFINE BUTTON oBtn;
          OF oDefPdf:oBar;
          NOBORDER;
          FONT oFont;
          TOP PROMPT "Cerrar";
          FILENAME "BITMAPS\XSALIR.BMP";
          ACTION oDefPdf:Close()

   oBtn:cToolTip:="Consultar Vinculos"

/*
   oDefPdf:oWnd:bResized:={||( oDefPdf:oVSplit:AdjLeft(), ;
                               oDefPdf:oHSplit:AdjRight())}
*/

   Eval( oDefPdf:oWnd:bResized )

   AEVAL(oDefPdf:oBar:aControls,{|o,n|o:SetColor(CLR_BLACK,oDp:nGris),;
                                     nCol:=nCol+o:nWidth()})

   oDefPdf:oBar:SetColor(0,oDp:nGris)

   oDefPdf:oBar:Refresh(.T.)

   oDefPdf:oBrw:SetColor(oDefPdf:nClrText,oDefPdf:nClrPane1)

RETURN .T.

FUNCTION RUNCLICK(nAt,cField)

  IF oDefPdf:oBrw:nGetColSel()=11

     oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt,04]:=SPACE(100)
     oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt,05]:=0
     oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt,06]:=0
     oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt,11]:=.F.

     oDefPdf:oBrw:DrawLine(.T.)

  ENDIF


RETURN .T.


FUNCTION ASIGNACAMPO(nAt,cField)
  LOCAL aLine   :={} 
  LOCAL nLen    :=0,nX
  LOCAL cMemo   :=STRTRAN(oDefPdf:cSql,CRLF,CHR(10))
  LOCAL aLines  :=_VECTOR(cMemo,CHR(10))
  LOCAL nLin    :=oDefPdf:oMemo:GetRow()
  LOCAL nCol    :=oDefPdf:oMemo:GetCol()
  LOCAL cLine   :=aLines[nLin]
  LOCAL cData   :="",cFind:=""
  LOCAL nRowSel :=oDefPdf:oBrw:nRowSel
  LOCAL nArrayAt:=oDefPdf:oBrw:nArrayAt

  DEFAULT  nAt     :=oDefPdf:oBrw:nArrayAt

  aLine   :=oDefPdf:oBrw:aArrayData[nAt]
  nLen    :=aLine[3]

  DEFAULT cField  :="{"+aLine[1]+"}"

  nX:=AT(" {",cField)

  IF nX>0

     cField:=SUBS(cField,nX+2,LEN(cField))
     cFind :=STRTRAN(cField,"{","")
     cFind :=STRTRAN(cField,"}","")

     nAt   :=ASCAN(oDefPdf:oBrw:aArrayData,{|a,n| ALLTRIM(a[1])==cFind})
     nAt   :=MAX(1,nAt)

  ENDIF

  cData:=SUBS(cLine,nCol,nLen)

  oDefPdf:oBrw:aArrayData[nAt,4 ]:=cData
  oDefPdf:oBrw:aArrayData[nAt,5 ]:=nLin
  oDefPdf:oBrw:aArrayData[nAt,6 ]:=nCol
  oDefPdf:oBrw:aArrayData[nAt,11]:=.T.

  oDefPdf:oBrw:DrawLine(.T.)

  oDefPdf:oBrw:Refresh(.f.)
  oDefPdf:oBrw:nRowSel :=nRowSel
  oDefPdf:oBrw:nArrayAt:=nArrayAt

RETURN .T.

/*
// Genera SCRIPT
*/
FUNCTION RUNLPNGETSQL()
  ? "AQUI VAMOS"
RETURN .T.

FUNCTION LISTARCAMPOS(nRow,nCol,z)
   LOCAL oMenu,oItem,aMemu:={},I
   LOCAL aData:=ACLONE(oDefPdf:oBrw:aArrayData),cLine:=""
   LOCAL aEnc :={},aCuerpo:={},aTotal:={}

   ADEPURA(aData,{|a,n| !Empty(a[4]) })

   AEVAL(aData,{|a,n| IF(LEFT(a[7],1)="H",AADD(aEnc   ,a[2]+" {"+a[1]+"}"),NIL),;
                      IF(LEFT(a[7],1)="B",AADD(aCuerpo,a[2]+" {"+a[1]+"}"),NIL),;
                      IF(LEFT(a[7],1)="T",AADD(aTotal ,a[2]+" {"+a[1]+"}"),NIL)})

   MENU oMenu POPUP

     MENUITEM oItem PROMPT "&Encabezado"

     MENU

        FOR I=1 TO LEN(aEnc)

           MENUITEM oItem PROMPT alltrim(aEnc[I])

           oItem:bAction:=BloqueCod([oDefPdf:ASIGNACAMPO(NIL,"]+aEnc[I]+[")])


        NEXT I

      ENDMENU

      SEPARATOR

      MENUITEM "&Cuerpo" ACTION 1=1

      MENU

        FOR I=1 TO LEN(aCuerpo)

          MENUITEM oItem PROMPT alltrim(aCuerpo[I])

          oItem:bAction:=BloqueCod([oDefPdf:ASIGNACAMPO(NIL,"]+aCuerpo[I]+[")])

        NEXT I

      ENDMENU

      SEPARATOR

      MENUITEM "&Totales" ACTION  1=1

      MENU

        FOR I=1 TO LEN(aTotal)

          MENUITEM oItem PROMPT alltrim(aTotal[I])

          oItem:bAction:=BloqueCod([oDefPdf:ASIGNACAMPO(NIL,"]+aTotal[I]+[")])

        NEXT I

      ENDMENU


   ENDMENU

   ACTIVATE MENU oMenu AT nRow, nCol OF oDefPdf:oMemo

RETURN .T.

FUNCTION FACDIGGRABAR(lSave)
   LOCAL cMemo:="",I,aData:=ACLONE(oDefPdf:oBrw:aArrayData),cLine:=""
   LOCAL aEnc :={}

   DEFAULT lSave:=.T.

   ADEPURA(aData,{|a,n| Empty(a[4]) })
 
   FOR I=1 TO LEN(aData)

     aData[I,07]:=LEFT(aData[I,07],1)

     cLine:=aData[I,1]+CHR(9)+;
            CTOO(aData[I,03],"C")+CHR(9)+;
            CTOO(aData[I,04],"C")+CHR(9)+;
            CTOO(aData[I,05],"C")+CHR(9)+;
            CTOO(aData[I,06],"C")+CHR(9)+;
            CTOO(aData[I,09],"C")+CHR(9)+;
            CTOO(aData[I,10],"C")+CHR(9)+;
            CTOO(aData[I,07],"C")

     cMemo:=cMemo+IF(Empty(cMemo),"",CHR(10))+cLine

   NEXT I

? cMemo

   IF lSave
     SQLUPDATE("DPPROVFACDIGITAL","PDF_PARAM",cMemo,oDefPdf:cWhere)
   ENDIF

RETURN cMemo

FUNCTION MEMOGOTO()
   LOCAL aLine:=oDefPdf:oBrw:aArrayData[oDefPdf:oBrw:nArrayAt]
   LOCAL nLin :=aLine[5]
   LOCAL nCol :=aLine[6]

   IF nLin>0
      oDefPdf:oMemo:GoToLine(nLin)
   ENDIF

   IF nCol>0
      oDefPdf:oMemo:GoToLine(nLin)
   ENDIF
 
RETURN .T.

/*
// innecesario
FUNCTION VERTOTAL()
  LOCAL nCol:=0
  LOCAL nLin:=0
  LOCAL nAt :=0
  LOCAL cIniText:="@INITOT"

  nAt:=ASCAN(oDefPdf:oBrw:aArrayData,{|a,n| a[1]=cIniText})

  IF nAt>0 

     nCol:=oDefPdf:oBrw:aArrayData[nAt,5]
     nLin:=oDefPdf:oBrw:aArrayData[nAt,6]

     IF nCol=0 .OR. nLin=0
       oDefPdf:oBtnGenPrg:MsgErr("Defina las Coordenadas LINEA Y COLUMNA del area de totales"+CRLF+"Campo de Señalización {INIITEM}" ,"Defina el Area de Totales",420,180)
       RETURN 
     ENDIF

     EJECUTAR("DPPROVFACDIGITALTOT",oDefPdf:cRif,oDefPdf:cTipDoc,oDefPdf:cRef,cIniText,nCol,nLin)

  ELSE

    oDefPdf:oBtnGenPrg:MsgErr("Defina las Coordenadas LINEA Y COLUMNA del area de totales"+CRLF+"Campo de Señalización {INIITEM}" ,"Defina el Area de Totales",420,180)

  ENDIF

RETURN .T.
*/

FUNCTION PLAGENPRG(lRun)
  LOCAL cPrgCode:=""
  LOCAL cField  :="PDF_PRG"
  LOCAL cCodigo :=ALLTRIM(oDefPdf:cRif)
  LOCAL bRun    :={||.T.}
  LOCAL cTitle  :="Lectura de Contenido Digital "+cCodigo
  LOCAL cFilPrg :=oDp:cBin+"TEMP\CODE_"+cCodigo+".PRG"
  LOCAL cParam  :=oDefPdf:FACDIGGRABAR(.F.)

  DEFAULT lRun:=.F.

  IF Empty(cParam)
     oDefPdf:oBtnGenPrg:MsgErr("Necesario Seleccionar los Campos asociados con el Documento")
     RETURN .F.
  ENDIF

  cPrgCode:=EJECUTAR("DPPROVFACDIGITALGET",oDefPdf:cMemo,cParam,.T.)

? cPrgCode,"cPrgCode"

  SQLUPDATE("DPPROVFACDIGITAL",cField,cPrgCode,oDefPdf:cWhere)

  DPWRITE(cFilPrg,cPrgCode)

  IF lRun
     EJECUTAR("RUNMEMO",cPrgCode,oDefPdf:cMemo,.T.)
  ELSE
     // (nOption,cCodigo,bRun,cPrgSave,cMemo,cTable,cField,cWhere,cTitle
     DPXBASEEDIT(3,cCodigo,bRun,NIL,cPrgCode,"DPPROVFACDIGITAL",cField,cPrgCode,cTitle)
  ENDIF

RETURN .T.
// EOF

