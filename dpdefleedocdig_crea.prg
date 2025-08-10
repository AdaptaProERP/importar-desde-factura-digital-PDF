// Programa   : DPDEFLEEDOCDIG_CREA
// Fecha/Hora : 23/10/2024 05:34:36
// Propósito  : Registro de Afiliados para acceder mediante SAS
// Creado Por : Juan Navas
// Llamado por: DPINIADDFIELD       
// Aplicación :
// Tabla      :

#INCLUDE "DPXBASE.CH"

PROCE MAIN()
   LOCAL aFields:={}
   LOCAL cCodigo,cDescri,lRun,cSql
   LOCAL oDb   :=OpenOdbc(oDp:cDsnData)
   LOCAL cTable:="DPDEFLEEDOCDIG" 


   IF !ISSQLFIND("DPTABLAS","TAB_NOMBRE"+GetWhere("=",cTable)) 

     AADD(aFields,{"DLD_CODIGO","C",006,0,"Código"            ,""})
     AADD(aFields,{"DLD_DESCRI","C",003,0,"Tipo de Documento" ,""})
     AADD(aFields,{"DLD_TIPO"  ,"C",003,0,"Tipo"              ,""})
     AADD(aFields,{"DLD_FECHA" ,"D",008,0,"Fecha"             ,""})
     AADD(aFields,{"DLD_ACTIVO","L",001,0,"Activo"            ,""})

     EJECUTAR("DPTABLEADD",cTable,"Definición de Lectura digital de documentos","<MULTIPLE>",aFields)

     EJECUTAR("SETPRIMARYKEY",cTable,"DLD_CODIGO,DLD_TIPO",.T.)

     AEVAL(aFields,{|a,n|  EJECUTAR("DPCAMPOSADD" ,cTable,a[1],a[2],a[3],a[4],a[5])})

  ENDIF

  IF !EJECUTAR("DBISTABLE",oDp:cDsnData,cTable,.F.)
     Checktable(cTable)
  ENDIF

RETURN .T.
// EOF
