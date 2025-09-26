// COPILOT Crear un nuevo Programa para leer documento digital desde este ejemplo 
// Programa Creado automáticamente por AdaptaPro desde las coordenas introducidas por el usuario
// Funciones DpXbase https://github.com/AdaptaProERP/kernel_source/blob/main/lib32.prg 

#INCLUDE "DPXBASE.CH"

PROCE MAIN(cMemo,lView) 
 LOCAL aLines:={},aView:={} 
 
 // Visualizar los Datos obtenidos desde archivo TXT 
 
 DEFAULT lView:=.T. 
 
 IF cMemo=NIL 
 cMemo:=[                                     PROYECTOS ADAPTAPRO ERP, C.A.                                                             Nro. de Control:  00-00000016]+CRLF+;
        []+CRLF+;
        [                              AV  PPAL DE LOS DOS CAMINOS EDIF CAUCA PISO 1 OF 14 URB                                     LOS  Factura:                            0000000015]+CRLF+;
        []+CRLF+;
        [                                     DOS CAMINOS CARACAS MIRANDA ZONA PORTAL 10710]+CRLF+;
        []+CRLF+;
        [                                                   RIF: J-404524142]+CRLF+;
        []+CRLF+;
        [                                                Tel: 0414-3000518 / 0414-2931707]+CRLF+;
        []+CRLF+;
        [Cliente:    PROYECTOS ADAPTAPRO      ERP,  C.A                                                                            Fecha de Emisión:                        24/10/2024]+CRLF+;
        []+CRLF+;
        [RIF:        J-404524142                                                                                                   Hora Emisión:                            09:00:00 am]+CRLF+;
        []+CRLF+;
        [Direccion:  CCS]+CRLF+;
        []+CRLF+;
        [Email:      jnadaptapro@gmail.com                                                                                         Fecha de Asignación]+CRLF+;
        []+CRLF+;
        [Telefonos:  +58 414.280.7133                                                                                              Numero de Control:                       14/02/2025]+CRLF+;
        []+CRLF+;
        [Cod. Op.                             Descripcion                                                                    Cant  P. Unit.       %    Descuento            Total]+CRLF+;
        []+CRLF+;
        [                                                                                                                          Bs.        Imp                           Bs.]+CRLF+;
        []+CRLF+;
        [24          Otros Servicios Contratados AdaptaPro                                                                   1     43.848,00      16    0,00                43.848,00]+CRLF+;
        []+CRLF+;
        [                 Subtotal         $  1.200,00      Tasa BCV US$: 36,5400                                                                 Subtotal Bs.              43.848,00]+CRLF+;
        []+CRLF+;
        [      Base Imponible IVA 16%      $  1.200,00      Formas de Pago                                                         Base Imponible IVA 16% Bs.               43.848,00]+CRLF+;
        []+CRLF+;
        [            Impuesto IVA 16%      $  192,00        CONTADO: 50.863,68                                                     Impuesto IVA 16% Bs.                     7.015,68]+CRLF+;
        []+CRLF+;
        [      Base Imponible IVA 15%      $        0,00                                                                           Base Imponible IVA 15% Bs.                          0,00]+CRLF+;
        []+CRLF+;
        [            Impuesto IVA 15%      $        0,00                                                                           Impuesto IVA 15% Bs.                                0,00]+CRLF+;
        []+CRLF+;
        [          Base Imponible IVA 8    $        0,00                                                                           Base Imponible IVA 8 Bs.                            0,00]+CRLF+;
        []+CRLF+;
        [            Impuesto IVA 8        $        0,00                                                                                Impuesto IVA 8 Bs.                             0,00]+CRLF+;
        []+CRLF+;
        [                 IGTF 3%          $        0,00                                                                                              IGTF 3% Bs                       0,00]+CRLF+;
        []+CRLF+;
        [                         Exento   $        0,00                                                                                              Exento Bs.                       0,00]+CRLF+;
        []+CRLF+;
        [                         Total    $  1.392,00                                                                                                 Total Bs.            50.863,68]+CRLF+;
        []+CRLF+;
        [      En caso de Factura emitida en divisas según artículo Nro. 25 del Decreto con rango valor y fuerza de ley que  establece el IVA modificado en GACETA OFICIAL  Nro. 6152]+CRLF+;
        []+CRLF+;
        [            de fecha 18/11/2014. Determinación del equivalente en dólares a la Tasa de Cambio Vigente al            15/09/2023 según BCV BS. por US$ 36,5400]+CRLF+;
        []+CRLF+;
        [Este documento se emite bajo la providencia administrativa Nro. SNAT/2014/0032 de fecha 31/07/2014. Imprenta NOVUS DESARROLLO]+CRLF+;
        []+CRLF+;
        [DIGITAL, C.A. RIF J-503000902, Autorizada según Providencia Administrativa Nro. SENIAT/INTI/007 de fecha 09/11/2022. Desde Nro. de]+CRLF+;
        []+CRLF+;
        [                                Control 00-00000001 Hasta Nro. 00-00002000 de fecha 19/11/2024.]+CRLF+;
        []+CRLF+;
        [                                                   PRUEBA]+CRLF+;
 [] // Fin del Memo
 ENDIF 
 // Lectura de Contenido
 cMemo   :=STRTRAN(cMemo,CRLF,CHR(10))
 aLines  :=_VECTOR(cMemo,CHR(10))
 oDocDig:TIPDOC    :=''                                                                              //Tipo de Documento
 oDocDig:RIFP      :=''                                                                              //RIF del Proveedor
 oDocDig:RIFC      :=''                                                                              //RIF del Cliente
 oDocDig:NOMBREC   :=''                                                                              //Nombre del Cliente
 oDocDig:NOMRIFP   :=''                                                                              //Nombre y RIF Proveedor Concatenado
 oDocDig:NOMBREP   :=''                                                                              //Nombre del Proveedor
 oDocDig:FECHA     :=CTOD("")                                                                        //Fecha Emisión
 oDocDig:FCHVEN    :=CTOD("")                                                                        //Fecha Vencimiento
 oDocDig:NUMERO    :=''                                                                              //Número
 oDocDig:CONTROL   :=''                                                                              //Control Fiscal
 oDocDig:INIITEM   :=0                                                                               //Inicio del Cuerpo <Body>
 oDocDig:CODIGO    :=''                                                                              //Código
 oDocDig:DESCRI    :=''                                                                              //Descripción
 oDocDig:CANT      :=0                                                                               //Cantidad
 oDocDig:PRECIO    :=0                                                                               //Precio
 oDocDig:TOTAL     :=0                                                                               //Total
 oDocDig:INITOT    :=0                                                                               //Inicio Area de Totales
 oDocDig:EXENTO    :=0                                                                               //Exento
 oDocDig:IVARD     :=0                                                                               //IVA 8%
 oDocDig:IVAGN     :=0                                                                               //IVA 16%
 oDocDig:IVAS1     :=0                                                                               //IVA 15%
 oDocDig:NETOBS    :=0                                                                               //Neto Bs
 oDocDig:NETOUSD   :=0                                                                               //Neto en Divisas
 oDocDig:DIVISA    :=0                                                                               //Valor del Dolar
 oDocDig:IGTF      :=0                                                                               //Monto del IGTF
 /*
 Lectura de Datos 
 */
 oDocDig:RIFC      :=SUBS(aLines[13],13,12)                                                          // RIF del Cliente
 oDocDig:NOMBREC   :=SUBS(aLines[11],13,80)                                                          // Nombre del Cliente
 oDocDig:FECHA     :=CTOO(SUBS(aLines[11],164,10,"D"))                                               // Fecha Emisión
 oDocDig:NUMERO    :=SUBS(aLines[3],164,20)                                                          // Número
 oDocDig:CONTROL   :=SUBS(aLines[1],146,20)                                                          // Control Fiscal
 oDocDig:IVAGN     :=CTOO(SUBS(aLines[29],164,19,"N"))                                               // IVA 16%
 oDocDig:NETOBS    :=CTOO(SUBS(aLines[45],164,19,"N"))                                               // Neto Bs
 
 IF lView 
  AADD(aView,{"RIFC      ",oDocDig:RIFC      ,"RIF del Cliente"}) 
  AADD(aView,{"NOMBREC   ",oDocDig:NOMBREC   ,"Nombre del Cliente"}) 
  AADD(aView,{"FECHA     ",oDocDig:FECHA     ,"Fecha Emisión"}) 
  AADD(aView,{"NUMERO    ",oDocDig:NUMERO    ,"Número"}) 
  AADD(aView,{"CONTROL   ",oDocDig:CONTROL   ,"Control Fiscal"}) 
  AADD(aView,{"IVAGN     ",oDocDig:IVAGN     ,"IVA 16%"}) 
  AADD(aView,{"NETOBS    ",oDocDig:NETOBS    ,"Neto Bs"}) 
  ViewArray(aView) 
 ENDIF 
 
RETURN NIL