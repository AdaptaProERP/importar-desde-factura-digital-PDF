// Programa   : DPDOCPROREADPDF
// Fecha/Hora : 13/06/2024 15:04:37
// Propósito  : Lectura de Archivos PDF para Ingresar documentos del Proveedor
// Creado Por : Automáticamente por BRWMAKER
// Llamado por: <DPXBASE>
// Aplicación : Gerencia 
// Tabla      : <TABLA>

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cCodigo,cWhere,cCodSuc,nPeriodo,dDesde,dHasta,cTitle,cTableA)
   LOCAL aData,aFechas,cFileMem:="USER\BRPLANTILLADOC.MEM",V_nPeriodo:=4,cCodPar
   LOCAL V_dDesde:=CTOD(""),V_dHasta:=CTOD("")
   LOCAL cServer:=oDp:cRunServer,aVars:={}
   LOCAL lConectar:=.F.,cSql

   oDp:cRunServer:=NIL

   IF !Empty(cServer)

     MsgRun("Conectando con Servidor "+cServer+" ["+ALLTRIM(SQLGET("DPSERVERBD","SBD_DOMINI","SBD_CODIGO"+GetWhere("=",cServer)))+"]",;
            "Por Favor Espere",{||lConectar:=EJECUTAR("DPSERVERDBOPEN",cServer)})

     IF !lConectar
        RETURN .F.
     ENDIF

   ENDIF 

   IF Type("oPdfTxt")="O" .AND. oPdfTxt:oWnd:hWnd>0
      EJECUTAR("BRRUNNEW",oPdfTxt,GetScript())
      RETURN oPdfTxt
   ENDIF

   IF Empty(oDp:hDllRtf) // Carga RTF
      oDp:hDLLRtf := LoadLibrary( "Riched20.dll" )
   ENDIF

   cTitle:="Lectura de factura Digital de Proveedores " +IF(Empty(cTitle),"",cTitle)

   oDp:oFrm:=NIL

   DEFAULT cCodSuc :=oDp:cSucursal,;
           nPeriodo:=4,;
           dDesde  :=CTOD(""),;
           dHasta  :=CTOD(""),;
           cWhere  :="",;
           cCodigo :="DPDPTOINVVISTA",;
           cTableA :="DPAUDELIMODCNF"	

   cWhere:="AEM_CLAVE"+GetWhere("=",cCodigo)

//    aData:=LEERDATA(HACERWHERE(dDesde,dHasta,cWhere),NIL,cServer,cTableA)

   aData:={}
   aData:=INIREADPDF(CURDRIVE()+":\"+CurDir()+"\factura_pdf\")
//   AADD(aData,{"","RIF_EMP","TIPDOC","DOC_NUMERO","DOC_CONTROL","DOC_RIF","DOC_NUMERO","DOC_FECHA","DOC_MTOBAS","DOC_MTOIVA","DOC_NETO","IMPRENTA",.F.})

   cSql :=oDp:cWhere

   IF Empty(aData)
      MensajeErr("no hay "+cTitle,"Información no Encontrada")
      RETURN .F.
   ENDIF

   ViewData(aData,cTitle,oDp:cWhere)

   oDp:oFrm:=oPdfTxt
            
RETURN .T. 

FUNCTION ViewData(aData,cTitle,cWhere_)
   LOCAL oBrw,oCol,aTotal:=ATOTALES(aData)
   LOCAL oFont,oFontB,oFontC
   LOCAL aPeriodos:=ACLONE(oDp:aPeriodos)
   LOCAL aCoors   :=GetCoors( GetDesktopWindow() )
   LOCAL oData    :=DATASET("FAVREADPDF","ALL")

   DEFINE FONT oFont  NAME "Tahoma" SIZE 0, -12 
   DEFINE FONT oFontB NAME "Tahoma" SIZE 0, -12 
   DEFINE FONT oFontC NAME "Courier New" SIZE 0, -12 

   DpMdi(cTitle,"oPdfTxt","") // BRPLANTILLADOC.EDT")

   // oPdfTxt:Windows(0,0,600,1010,.T.) // Maximizado

   oPdfTxt:Windows(0,0,aCoors[3]-(oDp:oBar:nHeight()+120),aCoors[4]-15,.T.) // Maximizado

   oPdfTxt:cPath  :=oData:Get("PATH"  ,CURDRIVE()+":\"+CurDir()+"\factura_pdf\")

   oPdfTxt:cPath  :=STRTRAN(oPdfTxt:cPath,"\"+"\","\")
   oPdfTxt:cPath  :=STRTRAN(oPdfTxt:cPath,"\"+"\","\")
   oPdfTxt:cPath  :=PADR(oPdfTxt:cPath,120)

   oPdfTxt:lMsgBar  :=.F.
   oPdfTxt:cPeriodo :=aPeriodos[nPeriodo]
   oPdfTxt:cCodSuc  :=cCodSuc
   oPdfTxt:nPeriodo :=nPeriodo
   oPdfTxt:cNombre  :=""
   oPdfTxt:dDesde   :=dDesde
   oPdfTxt:cServer  :=cServer
   oPdfTxt:dHasta   :=dHasta
   oPdfTxt:cWhere   :=cWhere
   oPdfTxt:cWhere_  :=cWhere_
   oPdfTxt:cWhereQry:=""
   oPdfTxt:cSql     :=oDp:cSql
   oPdfTxt:oWhere   :=TWHERE():New(oPdfTxt)
   oPdfTxt:cCodPar  :=cCodPar // Código del Parámetro
   oPdfTxt:lWhen    :=.T.
   oPdfTxt:cTextTit :="" // Texto del Titulo Heredado
   oPdfTxt:oDb      :=oDp:oDb
   oPdfTxt:cBrwCod  :=""
   oPdfTxt:lTmdi    :=.T.
   oPdfTxt:cWhereCli:=""
   oPdfTxt:cTitleCli:=NIL
   oPdfTxt:cCodigo  :=cCodigo
   oPdfTxt:oMemo    :=NIL
   oPdfTxt:cMemo    :=""
   oPdfTxt:cTableA  :=cTableA

   oPdfTxt:oBrw:=TXBrowse():New( IF(oPdfTxt:lTmdi,oPdfTxt:oWnd,oPdfTxt:oDlg ))
   oPdfTxt:oBrw:SetArray( aData, .F. )
   oPdfTxt:oBrw:SetFont(oFont)

   oPdfTxt:oBrw:lFooter     := .F.
   oPdfTxt:oBrw:lHScroll    := .T.
   oPdfTxt:oBrw:nHeaderLines:= 1
   oPdfTxt:oBrw:nDataLines  := 1
   oPdfTxt:oBrw:nFooterLines:= 1

   oPdfTxt:aData            :=ACLONE(aData)
   oPdfTxt:nClrText :=0
   oPdfTxt:nClrPane1:=16774120
   oPdfTxt:nClrPane2:=16771538

   AEVAL(oPdfTxt:oBrw:aCols,{|oCol|oCol:oHeaderFont:=oFont})


   oCol:=oPdfTxt:oBrw:aCols[1]
   oCol:cHeader      :='Archivo'
   oCol:bLClickHeader:= {|r,c,f,o| SortArray( o, oPdfTxt:oBrw:aArrayData ) } 
   oCol:nWidth       := 140

   oPdfTxt:oBrw:bClrStd               := {|oBrw,nClrText,aData|oBrw:=oPdfTxt:oBrw,aData:=oBrw:aArrayData[oBrw:nArrayAt],;
                                           oPdfTxt:nClrText,;
                                          {nClrText,iif( oBrw:nArrayAt%2=0, oPdfTxt:nClrPane1, oPdfTxt:nClrPane2 ) } }

   oPdfTxt:oBrw:bClrHeader            := {|| { oDp:nLbxClrHeaderText, oDp:nLbxClrHeaderPane}}
   oPdfTxt:oBrw:bClrFooter            := {|| { oDp:nLbxClrHeaderText, oDp:nLbxClrHeaderPane}}


   oPdfTxt:oBrw:bLDblClick:={|oBrw|oPdfTxt:RUNCLICK() }

   oPdfTxt:oBrw:bChange:={||oPdfTxt:BRWCHANGE()}
   oPdfTxt:oBrw:CreateFromCode()

   oPdfTxt:bValid   :={|| EJECUTAR("BRWSAVEPAR",oPdfTxt)}
   oPdfTxt:BRWRESTOREPAR()

//   @ 10,0 GET oPdfTxt:oMemo VAR oPdfTxt:cMemo  MULTI HSCROLL FONT oFontB

   @ 10,0 RICHEDIT oPdfTxt:oMemo VAR oPdfTxt:cMemo OF oPdfTxt:oWnd HSCROLL  FONT oFontC


   @ 0,0 SPLITTER oPdfTxt:oHSplit ;
         HORIZONTAL;
         PREVIOUS CONTROLS oPdfTxt:oBrw ;
         HINDS CONTROLS oPdfTxt:oMemo;
         TOP MARGIN 40 ;
         BOTTOM MARGIN 40 ;
         SIZE 300, 4  PIXEL ;
         OF oPdfTxt:oWnd ;
         _3DLOOK

  oPdfTxt:oWnd:oClient := oPdfTxt:oHSplit

  oPdfTxt:Activate({||oPdfTxt:ViewDatBar()})

  oData:End()

//  oPdfTxt:INIREADPDF()


RETURN .T.

/*
// Barra de Botones
*/
FUNCTION ViewDatBar()
   LOCAL oCursor,oBar,oBtn,oFont,oCol
   LOCAL oDlg:=IF(oPdfTxt:lTmdi,oPdfTxt:oWnd,oPdfTxt:oDlg)
   LOCAL nLin:=0
   LOCAL nWidth:=oPdfTxt:oBrw:nWidth()
   LOCAL nAltoBrw:=150

   DEFINE FONT oFont NAME "Tahoma" SIZE 0, -12 

   /*   
   //  Ubicamos el Area del Primer Objeto o Browse.
   */

   oPdfTxt:oBrw:Move(032,0,800,nAltoBrw,.T.)

   oPdfTxt:oHSplit:Move(oPdfTxt:oBrw:nHeight()+oPdfTxt:oBrw:nTop(),0)
   oPdfTxt:oMemo:Move(oPdfTxt:oBrw:nHeight()+oPdfTxt:oBrw:nTop()+5,0,800,400,.T.)

   oPdfTxt:oHSplit:AdjLeft()
   oPdfTxt:oHSplit:AdjRight()

   oPdfTxt:oBrw:GoBottom(.T.)
   oPdfTxt:oBrw:Refresh(.T.)

   DEFINE CURSOR oCursor HAND


   IF !oDp:lBtnText 
     DEFINE BUTTONBAR oBar SIZE 52-15,60-15 OF oDlg 3D CURSOR oCursor
   ELSE 
     DEFINE BUTTONBAR oBar SIZE oDp:nBtnWidth,oDp:nBarnHeight+6 OF oDlg 3D CURSOR oCursor 
   ENDIF 

   DEFINE FONT oFont  NAME "Tahoma"   SIZE 0, -10 BOLD

 // Emanager no Incluye consulta de Vinculos

   oPdfTxt:oFontBtn   :=oFont    
   oPdfTxt:nClrPaneBar:=oDp:nGris
   oPdfTxt:oBrw:oLbx  :=oPdfTxt

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\RUN.BMP";
          TOP PROMPT "Leer"; 
          ACTION oPdfTxt:INIREADPDF()

   oBtn:cToolTip:="Lectura de Archivo PDF"


   DEFINE BUTTON oBtn;  
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\PDF.BMP";
          TOP PROMPT "PDF"; 
          ACTION oPdfTxt:VERPDF()

   oBtn:cToolTip:="Ver Archivo PDF"


/*
   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\PASTE.BMP";
          TOP PROMPT "Copiar"; 
          ACTION (MsgMemo("Contenido Copiado en ClipBoard"),;
                  CLPCOPY(oPdfTxt:cMemo))

   oBtn:cToolTip:="Copiar en ClipBoard"


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\XSAVE.BMP";
          TOP PROMPT "Grabar"; 
          ACTION  oPdfTxt:TXTGUARDAR()

   oBtn:cToolTip:="Copiar en ClipBoard"

*/

   IF .T. .AND. Empty(oPdfTxt:cServer)

     DEFINE BUTTON oBtn;
            OF oBar;
            NOBORDER;
            FONT oFont;
            FILENAME "BITMAPS\VIEW.BMP";
            TOP PROMPT "Consulta"; 
            ACTION  EJECUTAR("BRWRUNLINK",oPdfTxt:oBrw,oPdfTxt:cSql)

     oBtn:cToolTip:="Consultar Vinculos"


   ENDIF

  
/*
   IF Empty(oPdfTxt:cServer) .AND. !Empty(SQLGET("DPBRWLNK","EBR_CODIGO","EBR_CODIGO"+GetWhere("=","PLANTILLADOC")))
*/

   IF ISSQLFIND("DPBRWLNKCONCAT","BRC_CODIGO"+GetWhere("=","PLANTILLADOC"))

       DEFINE BUTTON oBtn;
       OF oBar;
       NOBORDER;
       FONT oFont;
       FILENAME "BITMAPS\XBROWSE.BMP";
         TOP PROMPT "Detalles"; 
              ACTION  EJECUTAR("BRWRUNBRWLINK",oPdfTxt:oBrw,"PLANTILLADOC",oPdfTxt:cSql,oPdfTxt:nPeriodo,oPdfTxt:dDesde,oPdfTxt:dHasta,oPdfTxt)

       oBtn:cToolTip:="Ejecutar Browse Vinculado(s)"
       oPdfTxt:oBtnRun:=oBtn

       oPdfTxt:oBrw:bLDblClick:={||EVAL(oPdfTxt:oBtnRun:bAction) }


   ENDIF


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\AUDITORIA.BMP";
          TOP PROMPT "Auditar"; 
          ACTION oPdfTxt:VERAUDITORIA()

   oBtn:cToolTip:="Explorar en Pistas de Auditoria"


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\ZOOM.BMP";
          TOP PROMPT "Zoom"; 
          ACTION IF(oPdfTxt:oWnd:IsZoomed(),oPdfTxt:oWnd:Restore(),oPdfTxt:oWnd:Maximize())

   oBtn:cToolTip:="Maximizar"


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\XFIND.BMP";
          TOP PROMPT "Buscar"; 
         ACTION  EJECUTAR("BRWSETFIND",oPdfTxt:oBrw)

   oBtn:cToolTip:="Buscar"

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\FILTRAR.BMP";
          TOP PROMPT "Filtrar"; 
          ACTION  EJECUTAR("BRWSETFILTER",oPdfTxt:oBrw)

   oBtn:cToolTip:="Filtrar Registros"

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\OPTIONS.BMP",NIL,"BITMAPS\OPTIONSG.BMP";
          TOP PROMPT "Opciones"; 
          ACTION  EJECUTAR("BRWSETOPTIONS",oPdfTxt:oBrw);
          WHEN LEN(oPdfTxt:oBrw:aArrayData)>1

   oBtn:cToolTip:="Filtrar según Valores Comunes"

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME DPBMP("Search3.bmp");
          TOP PROMPT "Buscar"; 
          ACTION RTFFIND(oPdfTxt:oWnd,oPdfTxt:oMemo) 

/*
IF nWidth>300

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\REFRESH.BMP";
            TOP PROMPT "Refrescar"; 
              ACTION  oPdfTxt:BRWREFRESCAR()

   oBtn:cToolTip:="Refrescar"

ENDIF


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\CRYSTAL.BMP";
            TOP PROMPT "Crystal"; 
              ACTION  EJECUTAR("BRWTODBF",oPdfTxt)

   oBtn:cToolTip:="Visualizar Mediante Crystal Report"

*/

IF nWidth>400

 
     DEFINE BUTTON oBtn;
            OF oBar;
            NOBORDER;
            FONT oFont;
            FILENAME "BITMAPS\EXCEL.BMP";
              TOP PROMPT "Excel"; 
              ACTION  (EJECUTAR("BRWTOEXCEL",oPdfTxt:oBrw,oPdfTxt:cTitle,oPdfTxt:cNombre))

     oBtn:cToolTip:="Exportar hacia Excel"

     oPdfTxt:oBtnXls:=oBtn

ENDIF

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\html.BMP";
            TOP PROMPT "Html"; 
              ACTION  (EJECUTAR("BRWTOHTML",oPdfTxt:oBrw))

   oBtn:cToolTip:="Generar Archivo html"

   oPdfTxt:oBtnHtml:=oBtn

  

IF nWidth>300

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\PREVIEW.BMP";
            TOP PROMPT "Preview"; 
              ACTION  (EJECUTAR("BRWPREVIEW",oPdfTxt:oBrw))

   oBtn:cToolTip:="Previsualización"

   oPdfTxt:oBtnPreview:=oBtn

ENDIF

   IF ISSQLGET("DPREPORTES","REP_CODIGO","BRPLANTILLADOC")

     DEFINE BUTTON oBtn;
            OF oBar;
            NOBORDER;
            FONT oFont;
            FILENAME "BITMAPS\XPRINT.BMP";
              TOP PROMPT "Imprimir"; 
              ACTION  oPdfTxt:IMPRIMIR()

      oBtn:cToolTip:="Imprimir"

     oPdfTxt:oBtnPrint:=oBtn

   ENDIF

IF nWidth>700


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\QUERY.BMP";
          ACTION oPdfTxt:BRWQUERY()

   oBtn:cToolTip:="Imprimir"

ENDIF




   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\xTOP.BMP";
            TOP PROMPT "Primero"; 
              ACTION  (oPdfTxt:oBrw:GoTop(),oPdfTxt:oBrw:Setfocus())

IF nWidth>800 .OR. nWidth=0

   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\xSIG.BMP";
            TOP PROMPT "Avance"; 
              ACTION  (oPdfTxt:oBrw:PageDown(),oPdfTxt:oBrw:Setfocus())

  DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\xANT.BMP";
            TOP PROMPT "Anterior"; 
              ACTION  (oPdfTxt:oBrw:PageUp(),oPdfTxt:oBrw:Setfocus())

ENDIF


  DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\xFIN.BMP";
            TOP PROMPT "Ultimo"; 
              ACTION  (oPdfTxt:oBrw:GoBottom(),oPdfTxt:oBrw:Setfocus())


   DEFINE BUTTON oBtn;
          OF oBar;
          NOBORDER;
          FONT oFont;
          FILENAME "BITMAPS\XSALIR.BMP";
          TOP PROMPT "Cerrar"; 
          ACTION  oPdfTxt:Close()

  oPdfTxt:oBrw:SetColor(0,oPdfTxt:nClrPane1)

  EVAL(oPdfTxt:oBrw:bChange)
 
  oBar:SetColor(CLR_BLACK,oDp:nGris)

  AEVAL(oBar:aControls,{|o,n|o:SetColor(CLR_BLACK,oDp:nGris)})

  oBar:SetSize(nil,110-10,.T.)


  DEFINE FONT oFont  NAME "Tahoma"   SIZE 0, -11 BOLD

  @ 70,15 SAY " Carpeta "  RIGHT OF oBar BORDER SIZE 54,20 PIXEL COLOR oDp:nClrLabelText,oDp:nClrLabelPane FONT oFont PIXEL


  @ 70,70 BMPGET oPdfTxt:oPath VAR oPdfTxt:cPath NAME "BITMAPS\FOLDER5.BMP";
                              ACTION (cDir:=cGetDir(oPdfTxt:cPath),;
                              IIF(!EMPTY(cDir),oPdfTxt:oPath:VarPut(PADR(cDir,250),.t.),NIL)) OF oBar PIXEL SIZE 600,20 FONT oFont

  oPdfTxt:oPath:cToolTip:="Carpeta Origen de los archivos PDF, Presione F6"

  BMPGETBTN(oPdfTxt:oPath) // ,nil,13)


/*

  DEFINE FONT oFont  NAME "Tahoma"   SIZE 0, -11 BOLD

  @65,15 SAY " Código "       RIGHT OF oBar BORDER SIZE 74,20 PIXEL COLOR oDp:nClrLabelText,oDp:nClrLabelPane FONT oFont PIXEL
  @86,15 SAY " Descripción "  RIGHT OF oBar BORDER SIZE 74,20 PIXEL COLOR oDp:nClrLabelText,oDp:nClrLabelPane FONT oFont PIXEL

  @ 65,120-30 SAY oPdfTxt:oNombre PROMPT " "+SQLGET("DPPROGRA","PRG_DESCRI","PRG_CODIGO"+GetWhere("=",oPdfTxt:cCodigo));
              OF oBar PIXEL SIZE 467,20 BORDER BORDER COLOR oDp:nClrYellowText,oDp:nClrYellow FONT oFont

  @ 86,120-30 SAY " "+oPdfTxt:cCodigo+" ";
              OF oBar PIXEL SIZE 320,20 BORDER BORDER COLOR oDp:nClrYellowText,oDp:nClrYellow FONT oFont
*/
  
  oPdfTxt:oBar:=oBar
 
RETURN .T.

/*
// Evento para presionar CLICK
*/
FUNCTION RUNCLICK()
RETURN .T.


/*
// Imprimir
*/
FUNCTION IMPRIMIR()
RETURN .T.

FUNCTION LEEFECHAS()
RETURN .T.


FUNCTION HACERWHERE(dDesde,dHasta,cWhere_,lRun)
   LOCAL cWhere:=""

   DEFAULT lRun:=.F.

   // Campo fecha no puede estar en la nueva clausula
   IF ""$cWhere
     RETURN ""
   ENDIF

   IF !Empty(dDesde)
       
   ELSE
     IF !Empty(dHasta)
       
     ENDIF
   ENDIF


   IF !Empty(cWhere_)
      cWhere:=cWhere + IIF( Empty(cWhere),""," AND ") +cWhere_
   ENDIF

   IF lRun

     IF !Empty(oPdfTxt:cWhereQry)
       cWhere:=cWhere + oPdfTxt:cWhereQry
     ENDIF

     oPdfTxt:LEERDATA(cWhere,oPdfTxt:oBrw,oPdfTxt:cServer)

   ENDIF


RETURN cWhere


FUNCTION LEERDATA(cWhere,oBrw,cServer,cTableA)
   LOCAL aData:={},aTotal:={},oCol,cSql,aLines:={}
   LOCAL oDb

   DEFAULT cWhere:=""

   IF !Empty(cServer)

     IF !EJECUTAR("DPSERVERDBOPEN",cServer)
        RETURN .F.
     ENDIF

     oDb:=oDp:oDb

   ENDIF

   DEFAULT cTableA:="DPAUDELIMODCNF"

   cSql:=" SELECT AEM_FECHA,AEM_HORA,AEM_MEMO FROM "+cTableA+" "+CRLF+;
         " WHERE AEM_TABLA "+GetWhere("=","DPPROGRA")+" AND "+cWhere+CRLF+;
         " ORDER BY AEM_FECHA,AEM_HORA "

   cSql:=EJECUTAR("WHERE_VAR",cSql)

   oDp:lExcluye:=.T.

   aData:=ASQL(cSql,oDb)

   oDp:cWhere:=cWhere


   IF EMPTY(aData)
      aData:=EJECUTAR("SQLARRAYEMPTY",cSql,oDb)
   ENDIF
/*
   IF ValType(oBrw)="O"

      oPdfTxt:cSql   :=cSql
      oPdfTxt:cWhere_:=cWhere

      aTotal:=ATOTALES(aData)

      oBrw:aArrayData:=ACLONE(aData)
      oBrw:nArrayAt  :=1
      oBrw:nRowSel   :=1

      oPdfTxt:oBrw:aCols[1]:cFooter:=" #"+LSTR(LEN(aData))
   
      oBrw:Refresh(.T.)
      AEVAL(oPdfTxt:oBar:aControls,{|o,n| o:ForWhen(.T.)})

      oPdfTxt:SAVEPERIODO()

   ENDIF
*/
RETURN aData


FUNCTION SAVEPERIODO()
  LOCAL cFileMem:="USER\BRPLANTILLADOC.MEM",V_nPeriodo:=oPdfTxt:nPeriodo
  LOCAL V_dDesde:=oPdfTxt:dDesde
  LOCAL V_dHasta:=oPdfTxt:dHasta

  SAVE TO (cFileMem) ALL LIKE "V_*"

RETURN .T.

/*
// Permite Crear Filtros para las Búquedas
*/
FUNCTION BRWQUERY()
     EJECUTAR("BRWQUERY",oPdfTxt)
RETURN .T.

/*
// Ejecución Cambio de Linea 
*/
FUNCTION BRWCHANGE()
  LOCAL nAt,cMemo:=""
  LOCAL cFile:=oPdfTxt:oBrw:aArrayData[oPdfTxt:oBrw:nArrayAt,1]

  cFile:=ALLTRIM(oPdfTxt:cPath)+cFileNoExt(cFile)+".txt"

  IF !Empty(oPdfTxt:oBrw:aArrayData[oPdfTxt:oBrw:nArrayAt,1]) .AND. FILE(cFile)
     oPdfTxt:cMemo:=MemoRead(cFile)
  ENDIF

  oPdfTxt:oMemo:VarPut(oPdfTxt:cMemo,.T.)

 
RETURN NIL

/*
// Refrescar Browse
*/
FUNCTION BRWREFRESCAR()
    LOCAL cWhere


    IF Type("oPdfTxt")="O" .AND. oPdfTxt:oWnd:hWnd>0

      cWhere:=" "+IIF(!Empty("oPdfTxt":cWhere_),"oPdfTxt":cWhere_,"oPdfTxt":cWhere)
      cWhere:=STRTRAN(cWhere," WHERE ","")


      oPdfTxt:LEERDATA(oPdfTxt:cWhere_,oPdfTxt:oBrw,oPdfTxt:cServer)
      oPdfTxt:oWnd:Show()
      oPdfTxt:oWnd:Maximize()

    ENDIF

RETURN NIL

FUNCTION TXTGUARDAR()
  LOCAL cFile:=oDp:cBin+"TEMP\FILE.TXT"

  DPWRITE(cFile,oPdfTxt:cMemo)

//  SHELLEXECUTE(oDp:oFrameDp:hWND,"open",cFile)
  CursorWait()
//  MemoWrit(oRun:cFileTxt,OEMTOANSI(MemoRead(oRun:cFileTxt)))
  WinExec(  GetWinDir()+ "\NOTEPAD.EXE "+cFile)

RETURN .T.

FUNCTION BRWRESTOREPAR()
RETURN EJECUTAR("BRWRESTOREPAR",oPdfTxt)


FUNCTION VERAUDITORIA()
RETURN EJECUTAR("DPPROGRARECOVER",oPdfTxt:cCodigo,NIL,NIL,NIL,NIL,NIL,NIL,"DPAUDELIMODCNF_HIS")

FUNCTION INIREADPDF(cPath,oBrw)
  LOCAL oData:=DATASET("FAVREADPDF","ALL"),aFiles:={},aData:={},I

  DEFAULT cPath:=oData:Get("PATH",cPath)

// oPdfTxt:cPath:=ALLTRIM(oPdfTxt:cPath)

  IF !RIGHT(cPath,1)="\"
     cPath:=cPath+"\"
  ENDIF

  oData:Set("PATH",ALLTRIM(cPath))
  oData:Save()
  oData:End(.t.)

  aFiles:=EJECUTAR("FACDIGITALPDFREAD",ALLTRIM(cPath))

//ViewArray(aFiles)

  FOR I=1 TO LEN(aFiles)
     AADD(aData,{aFiles[I,1],aFiles[I,2],aFiles[I,3],aFiles[I,4],aFiles[I,5],aFiles[I,6],"DOC_NUMERO","DOC_FECHA","DOC_MTOBAS","DOC_MTOIVA","DOC_NETO",aFiles[I,7],.F.})
  NEXT I

  IF Empty(aFiles)
    AADD(aData,{"","RIF_EMP","TIPDOC","DOC_NUMERO","DOC_CONTROL","DOC_RIF","DOC_NUMERO","DOC_FECHA","DOC_MTOBAS","DOC_MTOIVA","DOC_NETO","IMPRENTA",.F.})
  ENDIF

  IF ValType(oBrw)="O"

    oPdfTxt:cPath:=PADR(oPdfTxt:cPath,250)

    IF !Empty(aData)

      oPdfTxt:oBrw:aArrayData:=ACLONE(aData)
      oPdfTxt:oBrw:Refresh(.T.)

      EVAL(oPdfTxt:oBrw:bChange)

    ENDIF

  ENDIF

RETURN ACLONE(aData)

FUNCTION VERPDF()
  LOCAL cFile:=ALLTRIM(oPdfTxt:cPath)+ALLTRIM(oPdfTxt:oBrw:aArrayData[oPdfTxt:oBrw:nArrayAt,1])


  IF FILE(cFile)
    SHELLEXECUTE(oDp:oFrameDp:hWND,"open",cFile)
  ENDIF

RETURN .T.
// EOF
