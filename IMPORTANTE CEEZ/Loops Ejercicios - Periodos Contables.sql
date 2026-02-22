-- Bucle para insertar datos en EJERCICIOS_CONTABLES:

BEGIN
    -- Inserta ejercicios contables desde 1993 hasta 2025
    FOR i IN 1993..2025 LOOP
        -- Verifica si el ejercicio contable ya existe
        DECLARE
            v_count INTEGER;
        BEGIN
            SELECT COUNT(*) INTO v_count
            FROM EJERCICIOS_CONTABLES
            WHERE EJC_CODIGO = i;

            -- Si no existe, lo inserta
            IF v_count = 0 THEN
                INSERT INTO EJERCICIOS_CONTABLES (
                    EJC_CODIGO, EJC_DESCRIPCION, EJC_FECHA_INICIO, EJC_FECHA_FIN, 
                    EJC_CERRADO, EJC_CANTIDAD_PERIODOS, EST_CODIGO, TMC_CODIGO
                ) VALUES (
                    i, 
                    'EJERCICIO CONTABLE ' || i, 
                    TO_DATE('01/01/' || i, 'DD/MM/YYYY'), 
                    TO_DATE('31/12/' || i, 'DD/MM/YYYY'),
                    CASE WHEN i = 2025 THEN 'N' ELSE 'S' END, 
                    12, 
                    'H', 
                    'PEPS'
                );
            END IF;
        END;
    END LOOP;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error al insertar ejercicios: ' || SQLERRM);
END;

-- Bucle para insertar datos en PERIODOS CONTABLES, itera sobre los que existen y luego crea los faltantes:

BEGIN
    -- Insertamos los periodos contables para los ejercicios contables desde 1993 hasta 2025
    FOR ejc IN 1993..2025 LOOP

        FOR pec IN 1..12 LOOP
            -- Verificamos si el periodo contable ya existe para el ejercicio:
            DECLARE
                v_count INTEGER;
                v_start_date DATE;
                v_end_date DATE;
            BEGIN
                SELECT COUNT(*) INTO v_count
                FROM PERIODOS_CONTABLES
                WHERE EJC_CODIGO = ejc AND PEC_CODIGO = pec;

                IF v_count = 0 THEN

                    CASE pec
                        WHEN 1 THEN
                            v_start_date := TO_DATE('01/01/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/01/' || ejc, 'DD/MM/YYYY');
                        WHEN 2 THEN
                            -- Febrero, considerando años bisiestos
                            IF MOD(ejc, 4) = 0 AND (MOD(ejc, 100) != 0 OR MOD(ejc, 400) = 0) THEN
                                v_start_date := TO_DATE('01/02/' || ejc, 'DD/MM/YYYY');
                                v_end_date := TO_DATE('29/02/' || ejc, 'DD/MM/YYYY');
                            ELSE
                                v_start_date := TO_DATE('01/02/' || ejc, 'DD/MM/YYYY');
                                v_end_date := TO_DATE('28/02/' || ejc, 'DD/MM/YYYY');
                            END IF;
                        WHEN 3 THEN
                            v_start_date := TO_DATE('01/03/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/03/' || ejc, 'DD/MM/YYYY');
                        WHEN 4 THEN
                            v_start_date := TO_DATE('01/04/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('30/04/' || ejc, 'DD/MM/YYYY');
                        WHEN 5 THEN
                            v_start_date := TO_DATE('01/05/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/05/' || ejc, 'DD/MM/YYYY');
                        WHEN 6 THEN
                            v_start_date := TO_DATE('01/06/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('30/06/' || ejc, 'DD/MM/YYYY');
                        WHEN 7 THEN
                            v_start_date := TO_DATE('01/07/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/07/' || ejc, 'DD/MM/YYYY');
                        WHEN 8 THEN
                            v_start_date := TO_DATE('01/08/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/08/' || ejc, 'DD/MM/YYYY');
                        WHEN 9 THEN
                            v_start_date := TO_DATE('01/09/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('30/09/' || ejc, 'DD/MM/YYYY');
                        WHEN 10 THEN
                            v_start_date := TO_DATE('01/10/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/10/' || ejc, 'DD/MM/YYYY');
                        WHEN 11 THEN
                            v_start_date := TO_DATE('01/11/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('30/11/' || ejc, 'DD/MM/YYYY');
                        WHEN 12 THEN
                            v_start_date := TO_DATE('01/12/' || ejc, 'DD/MM/YYYY');
                            v_end_date := TO_DATE('31/12/' || ejc, 'DD/MM/YYYY');
                    END CASE;

                    -- Insertamos el periodo contable
                    INSERT INTO PERIODOS_CONTABLES (
                        EJC_CODIGO, PEC_CODIGO, PEC_DESCRIPCION, PEC_FECHA_DESDE, 
                        PEC_FECHA_HASTA, PEC_CERRADO, PEC_FOLIO_DIARIO_DESDE, 
                        PEC_FOLIO_DIARIO_HASTA, EST_CODIGO
                    ) VALUES (
                        ejc, 
                        pec, 
                        CASE pec
                            WHEN 1 THEN 'ENERO ' || ejc
                            WHEN 2 THEN 'FEBRERO ' || ejc
                            WHEN 3 THEN 'MARZO ' || ejc
                            WHEN 4 THEN 'ABRIL ' || ejc
                            WHEN 5 THEN 'MAYO ' || ejc
                            WHEN 6 THEN 'JUNIO ' || ejc
                            WHEN 7 THEN 'JULIO ' || ejc
                            WHEN 8 THEN 'AGOSTO ' || ejc
                            WHEN 9 THEN 'SEPTIEMBRE ' || ejc
                            WHEN 10 THEN 'OCTUBRE ' || ejc
                            WHEN 11 THEN 'NOVIEMBRE ' || ejc
                            WHEN 12 THEN 'DICIEMBRE ' || ejc
                        END,
                        v_start_date, 
                        v_end_date,
                        'N', 
                        1, -- PEC_FOLIO_DIARIO_DESDE
                        9999, -- PEC_FOLIO_DIARIO_HASTA
                        'H'
                    );
                END IF;
            END;
        END LOOP;
    END LOOP;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error al insertar periodos contables: ' || SQLERRM);
END;

-- Tabla de PERIODOS_IVA, la limpiamos y recorremos desde 1993 hasta este año:

DELETE FROM PERIODOS_IVA WHERE 1=1;

DECLARE

    v_fecha_desde DATE;
    v_fecha_hasta DATE;
    v_piv_detalle VARCHAR2(20);
    v_piv_codigo VARCHAR2(10);
    v_count INT;
BEGIN
    -- Bucle para recorrer desde enero de 1993 hasta el mes actual
    FOR i IN 1993..EXTRACT(YEAR FROM SYSDATE) LOOP
        FOR j IN 1..12 LOOP
            -- Construcción de las fechas de inicio y fin del mes
            v_fecha_desde := TO_DATE(i || '-' || LPAD(j, 2, '0') || '-01', 'YYYY-MM-DD');
            v_fecha_hasta := LAST_DAY(v_fecha_desde);  -- Último día del mes
            
            -- (FM para eliminar los espacios y UPPER para mayúsculas)
            v_piv_detalle := UPPER(TO_CHAR(v_fecha_desde, 'FMMonth')) || ' ' || i;
            v_piv_codigo := TO_CHAR(i) || '/' || LPAD(j, 2, '0');
            
            -- Verificamos si ya existe el registro:
            SELECT COUNT(*) INTO v_count
            FROM PERIODOS_IVA
            WHERE PIV_DETALLE = v_piv_detalle;
            
            -- Si no existe, lo insertamos:
            IF v_count = 0 THEN
                INSERT INTO PERIODOS_IVA (
                    PIV_DETALLE,
                    PIV_FECHA_DESDE,
                    PIV_FECHA_HASTA,
                    PIV_FECHA_CIERRE,
                    EST_CODIGO,
                    PIV_CODIGO
                )
                VALUES (
                    v_piv_detalle,
                    v_fecha_desde,
                    v_fecha_hasta,
                    NULL,
                    'H',
                    v_piv_codigo
                );
            END IF;
        END LOOP;
    END LOOP;
END;
/









