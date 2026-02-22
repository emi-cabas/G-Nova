CREATE OR REPLACE FUNCTION GENERAR_CODIGO_BARRAS(p_cbt_numero NUMBER)
RETURN VARCHAR2
IS
  v_importe     VARCHAR2(8);
  v_fecha       VARCHAR2(5);
  v_cliente     VARCHAR2(14);
  v_cbt_numero  VARCHAR2(15);
  v_moneda      VARCHAR2(1);
  v_base        VARCHAR2(100);
  v_prefijo     VARCHAR2(4) := '6010';
  v_total       NUMBER := 0;
  v_dv1         NUMBER;
  v_dv2         NUMBER;
  v_multiplo    NUMBER;
  v_char        CHAR(1);
  v_digito      NUMBER;
  v_extendida   VARCHAR2(100);
BEGIN
  -- Obtener datos desde COMPROBANTES y COMPROBANTES_VENCIMIENTOS
  SELECT 
    LPAD(TO_CHAR(TRUNC(v.CBV_IMPORTE * 100)), 8, '0'),
    TO_CHAR(v.CBV_FECHA_VENCIMIENTO, 'YYDDD'),
    LPAD(TO_CHAR(c.SUM_NUMERO), 8, '0'),
    LPAD(TO_CHAR(c.CBT_NUMERO), 15, '0'),
    TO_CHAR(c.MON_CODIGO)
  INTO v_importe, v_fecha, v_cliente, v_cbt_numero, v_moneda
  FROM COMPROBANTES_VENCIMIENTOS v
  JOIN COMPROBANTES c ON v.CBT_NUMERO = c.CBT_NUMERO
  WHERE v.CBT_NUMERO = p_cbt_numero
    AND ROWNUM = 1;

  -- Armado del código base
  v_base := v_prefijo || v_importe || v_fecha || v_cliente || v_cbt_numero || v_moneda;

  -- Cálculo del primer dígito verificador
  v_total := 0;
  FOR i IN 1 .. LENGTH(v_base) LOOP
    IF i = 1 THEN
      v_multiplo := 1;
    ELSE
      CASE MOD(i - 1, 4)
        WHEN 0 THEN v_multiplo := 3;
        WHEN 1 THEN v_multiplo := 5;
        WHEN 2 THEN v_multiplo := 7;
        WHEN 3 THEN v_multiplo := 9;
      END CASE;
    END IF;

    v_char := SUBSTR(v_base, i, 1);
    v_digito := TO_NUMBER(v_char);
    v_total := v_total + (v_digito * v_multiplo);
  END LOOP;

  v_dv1 := MOD(TRUNC(v_total / 2), 10);

  -- Cálculo del segundo dígito verificador
  v_extendida := v_base || TO_CHAR(v_dv1);
  v_total := 0;

  FOR i IN 1 .. LENGTH(v_extendida) LOOP
    IF i = 1 THEN
      v_multiplo := 1;
    ELSE
      CASE MOD(i - 1, 4)
        WHEN 0 THEN v_multiplo := 3;
        WHEN 1 THEN v_multiplo := 5;
        WHEN 2 THEN v_multiplo := 7;
        WHEN 3 THEN v_multiplo := 9;
      END CASE;
    END IF;

    v_char := SUBSTR(v_extendida, i, 1);
    v_digito := TO_NUMBER(v_char);
    v_total := v_total + (v_digito * v_multiplo);
  END LOOP;

  v_dv2 := MOD(TRUNC(v_total / 2), 10);

  RETURN v_base || TO_CHAR(v_dv1) || TO_CHAR(v_dv2);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RETURN 'CBT_NUMERO no encontrado';
END;
/


🔹 Lógica de construcción del código
Importe: Se toma CBV_IMPORTE y se multiplica por 100 para convertirlo a centavos. Se formatea a 8 dígitos con ceros a la izquierda.

Fecha de vencimiento: Se convierte a formato juliano YYDDD (año de dos dígitos + día del año).

Cliente: Se toma SUM_NUMERO y se formatea a 8 dígitos.

Número de comprobante: Se toma CBT_NUMERO y se formatea a 15 dígitos (los que arrancan con 2025 tienen 15 dígitos).

Moneda: Se toma MON_CODIGO directamente (MON_CODIGO = 1 es ARS).

Verificadores:

Primer dígito: Se aplica una secuencia de multiplicadores (1, 3, 5, 7, 9, luego 3, 5, 7, 9…) sobre cada dígito del código base. Se suman los productos, se divide por 2, y se toma el módulo 10 del resultado.

Segundo dígito: Se agrega el primer dígito al final del código base y se repite el mismo proceso.