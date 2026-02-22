INSERT INTO TIPOS_IVA (TIV_CODIGO, TIV_DESCRIPCION, TIV_DISCRIMINA, TIV_EXENTO, TIV_GENERA_IVA, TIV_CODIGO_AFIP)
        VALUES ('S/I', 'SIN INFORMACION', 'N', 'S', 'N', '00'); -- Antes de insertar EMPRESAS tenemos que insertar este registro ya que
        -- no podemos dejar nulos en este campo y muchos registros vinieron sin este dato.
INSERT INTO TIPOS_IVA (TIV_CODIGO, TIV_DESCRIPCION, TIV_DISCRIMINA, TIV_EXENTO, TIV_GENERA_IVA, TIV_CODIGO_AFIP)
        VALUES ('NI', 'RESPONSABLE NO INSCRIPTO', 'N', 'N', 'N', '00');

INSERT INTO TIPOS_IVA (TIV_CODIGO, TIV_DESCRIPCION, TIV_DISCRIMINA, TIV_EXENTO, TIV_GENERA_IVA, TIV_CODIGO_AFIP)
        VALUES ('NR', 'NO RESPONSABLE', 'N', 'S', 'N', '07');

        INSERT ALL
            INTO TIPOS_IDENTIFICADORES (TID_CODIGO, TID_DESCRIPCION, TID_DESCRIPCION_CORTA, TID_CODIGO_AFIP)
            VALUES ('LE', 'LIBRETA ENR', 'LIB ENR', '89')
            INTO TIPOS_IDENTIFICADORES (TID_CODIGO, TID_DESCRIPCION, TID_DESCRIPCION_CORTA, TID_CODIGO_AFIP)
            VALUES ('LC', 'LIBRETA CIVICA', 'LIB CIV', '90')
            INTO TIPOS_IDENTIFICADORES (TID_CODIGO, TID_DESCRIPCION, TID_DESCRIPCION_CORTA, TID_CODIGO_AFIP)
            VALUES ('CIE', 'CEDULA IDENTIDAD EXT.', 'CED. EXT', '94')
        SELECT * FROM DUAL;

-- Si inserta empresas pero hay algunas que quedan afuera verificar si no es por el error de constraint EMP_UK:

-- BORRAR LA CONSTRAINT DE UNIQUE KEY EN EMP_CUIT:
ALTER TABLE EMPRESAS DROP CONSTRAINT EMP_UK;

-- BORRAMOS LA CONSTRAINT PERO SI EL ÍNDICE PERSISTE HAY QUE ELIMINARLO MANUALMENTE:
DROP INDEX EMP_UK;

-- Luego tenemos un problema con LOC_NUMERO = 0, la agrego a la tabla de localidades.

-- Agregamos NI a la tabla TIPOS_IVA

INSERT INTO TIPOS_IVA (TIV_CODIGO, TIV_DESCRIPCION, TIV_DISCRIMINA, TIV_EXENTO, TIV_GENERA_IVA, TIV_CODIGO_AFIP)
        VALUES ('NI', 'NO INSCRIPTO', 'N', 'S', 'N', '00');

-- Se eliminó el índice porque habían varias empresas con el mismo ID (CUIT):

SELECT INDEX_NAME
FROM USER_INDEXES
WHERE TABLE_NAME = 'EMPRESAS';

SELECT COUNT(DISTINCT EMP_NUMERO) AS REGISTROS
FROM EMPRESAS;

DELETE FROM EMPRESAS WHERE EMP_NUMERO >= 2;

-- Para consultar los registros faltantes en cada tabla:

WITH NUMEROS_CONSECUTIVOS AS (
    SELECT LEVEL AS NUMERO
    FROM DUAL
    CONNECT BY LEVEL <= (SELECT MAX(EMP_NUMERO) FROM EMPRESAS)
),
FALTANTES AS (
    SELECT NUMERO
    FROM NUMEROS_CONSECUTIVOS
    MINUS
    SELECT EMP_NUMERO
    FROM EMPRESAS
)
SELECT NUMERO AS NUMEROS_FALTANTES
FROM FALTANTES
ORDER BY NUMERO;

-- Se insertaron correctamente 36491 registros, todos los registros.

-- En accionistas hacer un ajuste para insertar los 21 registros que no pudieron insertarse.

-- Agregamos 0 en DISTRITOS como SIN DISTRITO para que puedan insertarse.

-- En SUMINISTROS SRU_NUMERO (Servicios Rutas viene con muchos 0) HAY UN ERROR DE RESTRICCIÓN. 

-- SRU = 81 no se encuentra en la lista de SERVICIOS_RUTAS

-- Hay un total de 30258 registros en SUMINISTROS de los cuales se pudieron insertar 23302.

/* 1. No pueden ir NULOS en SUM_FECHA_ALTA. En este caso mismo tratamiento que EMPRESAS y se asigna una fecha mínima
THEN TO_DATE('01-01-7077', 'DD-MM-YYYY').
2. SUM_FECHA_CARGA tampoco puede ir nulo, mismo tratamiento que EMPRESAS.

Luego de estas correcciones se insertaron en total 28729 de 28763. Faltan 34 registros pendientes para insertarse.

-- SUMINISTROS_CONCEPTOS: ver desactivar la constraint para poder limpiar la tabla en su totalidad. (Relación con tabla Conceptos).

-- Poner a todos el 7 en Conceptos Unidades Medidas. (Armar script).










