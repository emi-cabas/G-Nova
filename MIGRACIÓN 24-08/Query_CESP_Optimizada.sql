SELECT DISTINCT
  -- 1. Tipo de comprobante (2 caracteres)
  LPAD(
    CASE 
    WHEN D.TCO_CODIGO = 'FCCA' THEN '001'  -- FACTURA CLIENTE A
    WHEN D.TCO_CODIGO = 'FCCB' THEN '006'  -- FACTURA CLIENTE B
    WHEN D.TCO_CODIGO = 'FCCSA' THEN '017' -- SERVICIOS A
    WHEN D.TCO_CODIGO = 'FCCSB' THEN '018' -- SERVICIOS B
    WHEN D.TCO_CODIGO = 'FCCSC' THEN '029' -- SERVICIOS C
    WHEN D.TCO_CODIGO = 'FCCSM' THEN '059' -- SERVICIOS M
    WHEN D.TCO_CODIGO = 'FCCSE' THEN '019' -- EXPORTACIÓN
    WHEN D.TCO_CODIGO = 'FCEMA' THEN '201' -- FCE MiPyME A
    WHEN D.TCO_CODIGO = 'FCEMC' THEN '211' -- FCE MiPyME C
    WHEN D.TCO_CODIGO = 'FCPA' THEN '001'  -- PROVEEDOR A
    WHEN D.TCO_CODIGO = 'FCPB' THEN '006'  -- PROVEEDOR B
    WHEN D.TCO_CODIGO = 'FCPC' THEN '011'  -- PROVEEDOR C
    WHEN D.TCO_CODIGO = 'FCPM' THEN '051'  -- PROVEEDOR M
    WHEN D.TCO_CODIGO = 'FCCX' THEN '099'  -- CLIENTES X
    WHEN D.TCO_CODIGO = 'FCPX' THEN '099'  -- PROVEEDOR X
    WHEN D.TCO_CODIGO = 'FCRX' THEN '099'  -- RECONEXIÓN
    ELSE '000'                             -- Código desconocido
  END, 2, '0'
  ) ||

  -- 2. Punto de venta (5 caracteres, ceros a la izquierda)
  LPAD(D.PVT_NUMERO, 5, '0') ||

  -- 3. Número de comprobante legal (8 caracteres, ceros a la izquierda)
  LPAD(D.CBT_NUMERO_LEGAL, 8, '0') ||

  -- 4. Número de comprobante interno (50 caracteres, espacios a la derecha)
  RPAD(LPAD(D.CBT_NUMERO, 25, '0'), 50, ' ') ||

  -- 5. Fecha de emisión (AAAAMMDD)
  TO_CHAR(D.CBT_FECHA_EMISION, 'YYYYMMDD') ||
  
  -- 6. Tipo de Servicio ('E' = Energía Eléctrica):
  'E' ||
  
  -- 7. Dispone de la información del usuario? (En todos los registros figura 'N'):
  'N' ||
  
  -- 8. Tipo de Documento según tabla ARCA (Numérico) - En todos los registros sale 99:
  LPAD(D.TID_CODIGO_AFIP, 2, '0') ||
  
  -- 9. Número de documento - En todos los registros figura nulo:
  RPAD(' ', 20, ' ') ||
  
  -- 10. Denominación del usuario - NULL en todos los registros:
  RPAD(' ', 50, ' ') ||
  
  -- 11. ID del usuario (SUM_NUMERO)
  RPAD(LPAD(D.SUM_NUMERO, 7, '0'), 50, ' ') ||
  
  -- 12. Identificación impositiva del usuario - REVISAR TABLA DE TIPOS DE IVA.
  LPAD(D.TIV_CODIGO_AFIP, 2, '0') ||
  
  -- 13. El usuario es propietario? (NULLS todos los registros):
   ' ' ||
   
   -- 14. Dispone de la información del titular del servicio? En todos los casos se coloca 'S':
   CASE WHEN D.EMP_DOCUMENTO_NUMERO <> 0 THEN 'S' ELSE 'N' END||
   
   -- 15. Tipo de documento del titular según tabla de AFIP:
   LPAD(D.TID_CODIGO_AFIP, 2, '0') ||
   
   -- 16. Número de documento del titular:
   RPAD(D.EMP_DOCUMENTO_NUMERO, 20, ' ') ||
   
   -- 17. Denominación del titular del servicio:
   RPAD(D.EMP_RAZON_SOCIAL, 50, ' ') ||
   
   -- 18. ID Impositivo del titular del servicio:
   LPAD(D.TIV_CODIGO_AFIP, 2, '0') ||
   
   -- 19. El titular del servicio es propietario? ('S' en todos los registros:
   'S' ||
   
   -- 20. Dispone de la información del Titular del Inmueble? ('N' en todos los registros):
   'N' ||
   
   -- 21. Tipo de Documento del Titular del Inmueble
   LPAD(D.TID_CODIGO_AFIP, 2, '0') ||
   
   -- 22. Número de Documento del Titular del Inmueble
   RPAD(' ', 20, ' ') ||
   
   -- 23. Denominación del Titular del Inmueble
   RPAD(' ', 50, ' ') ||
   
   -- 24. Dispone de la información del domicilio del usuario del servicio?
   'N' ||
   
   -- 25. Calle del domicilio del usuario del servicio
   RPAD(' ', 30, ' ') ||
   
   -- 26. Número de puerta del domicilio del usuario del servicio
   RPAD(' ', 6, ' ') ||
   
   -- 27. Piso del domicilio del usuario del servicio
   RPAD(' ', 5, ' ') ||
   
   -- 28. Depto/Oficina del domicilio del usuario del servicio
   RPAD(' ', 5, ' ') ||
   
   -- 29. Código Postal del domicilio del usuario del servicio
   RPAD(' ', 8, ' ') ||
   
   -- 30. Localidad del domicilio del usuario del servicio
   RPAD(' ', 30, ' ') ||
   
   -- 31. Partido del domicilio del usuario del servicio
   RPAD(' ', 50, ' ') ||
   
   -- 32.  Código de Provincia del domicilio del usuario del servicio
   '19' ||
   
   -- 33. Dispone de la información del domicilio del titular del servicio?
   'N' ||
   
   -- 34. Calle del domicilio del titular del servicio:
   
   RPAD(' ', 30, ' ') ||
   
   -- 35. Número de puerta del domicilio del titular del servicio:
   RPAD(' ', 6, ' ') ||
   
   -- 36. Piso del domicilio del titular del servicio
   RPAD(' ', 5, ' ') ||
   
   -- 37. Dpto/Oficina del domicilio del titular del servicio
   RPAD(' ', 5, ' ') ||
   
   -- 38. Código Postal del domicilio del titular del servicio:
   RPAD(' ', 8, ' ') ||
   
   -- 39.  Localidad del domicilio del titular del servicio:
   RPAD(' ', 30, ' ') ||
   
   -- 40. Partido del domicilio del titular del servicio:
   RPAD(' ', 50, ' ') ||
   
   -- 41. Código de Provincia del domicilio del titular del servicio:
   '19' ||
   
   -- 42. Dispone de la información del domicilio del Inmueble?
   'S' ||
   
   -- 43. Calle del domicilio del inmueble:
   RPAD(D.SUM_DOMICILIO_ALTERNATIVO, 30, ' ') ||
   
   -- 44.  Número de puerta del domicilio del inmueble:
   RPAD('0000', 6, ' ') ||
   
   -- 45.  Piso del domicilio del inmueble:
   RPAD('00', 5, ' ') ||
   
   -- 46. Dpto/Oficina del domicilio del inmueble:
   RPAD(' ', 5, ' ') ||
   
   -- 47. Código Postal del domicilio del inmueble:
   RPAD(D.CPL_CODIGO_POSTAL, 8, ' ') ||
   
   -- 48. Localidad del domicilio del inmueble:
   RPAD(D.LOC_DESCRIPCION, 30, ' ') ||
   
   -- 49. Partido del domicilio del inmueble:
   RPAD(D.LOC_DESCRIPCION, 50, ' ') ||
   
   -- 50. Código de Provincia del domicilio del titular del servicio:
   '19' ||
   
   -- 51. Nomenclatura Catastral del domicilio del inmueble:
   RPAD('000000000000000', 98, ' ') ||
   
  -- 52. Periodicidad (según tabla ARCA):
  '1' ||
  
   -- 53. Período de servicio desde (formato 'YYYYMMDD'): 
   RPAD(NVL(TO_CHAR(D.LES_FECHA_ANTERIOR, 'YYYYMMDD'), '        '), 8, ' ') ||

   -- 54. Período de servicio hasta (formato 'YYYYMMDD'): 
   RPAD(NVL(TO_CHAR(D.LES_FECHA_ALTA, 'YYYYMMDD'), '        '), 8, ' ') ||

   -- 55. Fecha primer vencimiento de pago (formato 'YYYYMMDD'):
   RPAD(TO_CHAR(D.CBV_FECHA_VENCIMIENTO, 'YYYYMMDD'), 8, ' ') ||

   -- 56. Fecha segundo vencimiento de pago (formato 'YYYYMMDD'):
   RPAD(TO_CHAR(D.CBV_FECHA_VENCIMIENTO + 15, 'YYYYMMDD'), 8, ' ') ||

   -- 57. Categoría tarifaria:
   RPAD(D.SCA_DESCRIPCION, 50, ' ') ||
   
   -- 58. Subcategoría tarifaria:
   RPAD(' ', 50, ' ') ||
   
   -- 59. Cantidad consumo:
   LPAD(TO_CHAR(D.LSI_CANTIDAD_UNIDADES * 1000, 'FM9999999999990'), 15, '0') ||
   
   -- 60. Tipo de consumo:
   '1' ||
   
   -- 61. Recibe subsidio? En todos los casos tienen 'N':
    'N' ||
   
   -- 62. CARGO FIJO sin SUBSIDIO (12 enteros, 3 decimales):
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO = 140 OR CIT.CPT_NUMERO = 202501000000018
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||

    -- 63. CARGO VARIABLE sin SUBSIDIO (12 enteros, 3 decimales):
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO = 2 OR CIT.CPT_NUMERO = 202501000000019
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 64. CARGO FIJO con SUBSIDIO (12 enteros, 3 decimales):
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO = 140 OR CIT.CPT_NUMERO = 202501000000018
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||

    -- 65. CARGO VARIABLE con SUBSIDIO (12 enteros, 3 decimales):
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO = 2 OR CIT.CPT_NUMERO = 202501000000019
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 66. Signo de importe gravado por IVA, 0 si es positivo 1 si es negativo:
    CASE WHEN D.CBT_IMPORTE_GRAVADO_POR_IVA >= 0 THEN '0' ELSE '1' END ||
    
    -- 67. Importe Neto Gravado 1er vencimiento
    LPAD(TO_CHAR(D.CBT_IMPORTE_GRAVADO_POR_IVA * 100, 'FM999999999999990'), 15, '0') ||
    
    -- 68. Signo importe IVA 1er vencimiento:
    CASE WHEN D.CBT_IMPORTE_GRAVADO_POR_IVA >= 0 THEN '0' ELSE '1' END ||
    
    -- 69. Importe IVA 1er vencimiento:
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO IN (9, 202502000000001,
    202411000000008, 201804000000003, 201804000000001, 201805000000001)
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 70. Alícuota de IVA aplicada según tabla de ARCA:
    CASE WHEN D.CBT_IMPORTE_GRAVADO_POR_IVA IS NULL OR D.CBT_IMPORTE_GRAVADO_POR_IVA = 0 THEN '3'
    WHEN CIT.CPT_NUMERO = 201804000000003 THEN '4'
    WHEN CIT.CPT_NUMERO = 201804000000001 THEN '5'
    WHEN CIT.CPT_NUMERO = 201805000000001 THEN '6' ELSE '3' END ||
    
    -- 71. Signo importe Total Conceptos que no integran el Importe Neto Gravado
    '0' ||
   
    -- 72. Importe Total Conceptos que no integran el Importe Neto Gravado 1er vencimiento -- VER TODOS LOS CONCEPTOS QUE NO GRAVAN,
    -- hasta ahora veo que son Percepción de IIBB de NQN y CANON MUNICIPAD.
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO IN (8, 62, 201906000000007, 201805000000015,
    201908000000004)
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 73. Signo importe Operaciones Exentas 1er vencimiento:
    '0' ||
    
    -- 74. Importe Operaciones Exentas 1er vencimiento:
    LPAD(TO_CHAR((D.CBT_IMPORTE_NETO - D.CBT_IMPORTE_GRAVADO_POR_IVA) * 100, 'FM999999999999990'), 15, '0' ) ||
    
    -- 75. Signo Importe Percepciones o Pagos a Cuenta Impuestos Nacionales 1er vencimiento:
    '0' ||
    
    -- 76. Importe Percepciones o Pagos a Cuenta Impuestos Nacionales 1er vencimiento (en todos sale NULO):
    '000000000000000' ||
    
    -- 77. Signo importe Ingresos Brutos 1er vencimiento:
    '0' ||

    -- 78. Importe Ingresos Brutos 1er vencimiento (conceptos de Percepción de IIBB NQN):
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO IN (62, 201906000000007)
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 79. Signo importe Impuestos Municipales 1er vencimiento:
    '0' ||
    
    -- 80. Importe Impuestos Municipales 1er vencimiento:
    LPAD(TO_CHAR((SELECT SUM(CIT.CIT_IMPORTE) * 100 FROM COMPROBANTES_ITEMS CIT WHERE CIT.CPT_NUMERO IN (8, 201805000000015)
    AND CIT.CBT_NUMERO IN (D.CBT_NUMERO)),
    'FM999999999999990'), 15, '0') ||
    
    -- 81. Signo importe Impuestos Internos 1er vencimiento:
    '0' ||
    
    -- 82. Importe Impuestos Internos 1er vencimiento (en todos hay nulos):
    '000000000000000' ||
    
    -- 83. Signo importe de Otros Tributos Nacionales 1er vencimiento:
    '0' ||
    
    -- 84. Importe de Otros Tributos Nacionales 1er vencimiento (todos nulos):
    '000000000000000' ||

    -- 85. Signo importe Otros Tributos Provinciales / Municipales 1er vencimiento
    '0' ||
    
    -- 86.  Importe Otros Tributos Provinciales / Municipales 1er vencimiento (todos nulos):
    '000000000000000' ||

    -- 87. Signo Importe Total 1er vencimiento:
    '0' ||
    
    -- 88. Importe Total 1er vencimiento (importe bruto):
    LPAD(TO_CHAR(D.CBT_IMPORTE_BRUTO * 1000, 'FM9999999999990'), 15, '0') ||
    
    -- 89. Signo Importe Total a Pagar 2do vencimiento:
    '0' ||
    
    -- 90. Importe Total a Pagar 2do vencimiento:
    '000000000000000' ||
    
    -- 91. Signo importe IVA por Recargo 2do vencimiento:
    '0' ||
    
    -- 92. Importe IVA por Recargo 2do vencimiento:
    '000000000000000' ||
    
    -- 93. Signo Importe Percepciones o Pagos a Cuenta Impuestos Nacionales 2do vencimiento:
    '0' ||
    
    -- 94. Importe Percepciones o Pagos a Cuenta Impuestos Nacionales 2do vencimiento:
    '000000000000000' ||
    
    -- 95. Signo importe de Otros Conceptos por el Recargo 2do vencimiento:
    '0' ||
    
    -- 96. Importe de Otros Conceptos por el Recargo 2do vencimiento:
    '000000000000000' ||
    
    -- 97. Signo Otros Conceptos Gravados:
    '0' ||
    
    -- 98. Importe Otros Conceptos Gravados:
    '000000000000000' ||
    
    -- 99. Signo Importe IVA:
    '0' ||
    
    -- 100. Importe IVA:
    '000000000000000' ||

    -- 101. Signo Otros Conceptos No Gravados y Exentos:
    '0' ||
    
    -- 102. Importe Otros Conceptos No Gravados y Exentos:
    '000000000000000' ||
    
    -- 103. Signo Otros Tributos:
    '0' ||
    
    -- 104. Importe Otros Tributos:
    '000000000000000' ||
    
    -- 105. Signo Importe Final 1er Vencimiento:
    '0' ||
    
    -- 106. Importe Final 1er Vencimiento:
    LPAD(TO_CHAR(D.CBT_IMPORTE_BRUTO * 1000, 'FM9999999999990'), 15, '0') ||
    
    -- 107. Signo Importe Final 2do Vencimiento:
    '0' ||
    
    -- 108. Importe Final 2do Vencimiento:
    '000000000000000' ||
    
    -- 109. Signo Importe Neto Gravado Otros Conceptos por cuenta y orden de Terceros:
    '0' ||
    
    -- 110. Importe Neto Gravado Otros Conceptos por cuenta y orden de Terceros:
    '000000000000000' ||

    -- 111. Signo Importe IVA s/Neto Gravado Otros Conceptos por cuenta y orden de Terceros:
    '0' ||
    
    -- 112. Importe IVA s/Neto Gravado Otros Conceptos por cuenta y orden de Terceros:
    '000000000000000' ||
    
    -- 113. Alícuota de IVA s/Neto Gravado Otros Conceptos por cuenta y orden de Terceros:
    CASE WHEN D.CBT_IMPORTE_GRAVADO_POR_IVA IS NULL OR D.CBT_IMPORTE_GRAVADO_POR_IVA = 0 THEN '3'
    WHEN CIT.CPT_NUMERO = 201804000000003 THEN '4'
    WHEN CIT.CPT_NUMERO = 201804000000001 THEN '5'
    WHEN CIT.CPT_NUMERO = 201805000000001 THEN '6' ELSE '3' END ||
    
    -- 114. Signo Importe Subsidio s/ Otros Conceptos por cuenta y orden de Terceros:
    '0' ||
    
    -- 115.  Importe Subsidio s/ Otros Conceptos por cuenta y orden de Terceros:
    '000000000000000' as Registro

   
   
    FROM DATOS D
    JOIN COMPROBANTES_ITEMS CIT ON CIT.CBT_NUMERO = D.CBT_NUMERO