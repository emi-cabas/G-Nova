BEGIN    
        /* CARGA DE ACTIVIDADES */
        DECLARE
        V1       VARCHAR2(20000); -- MAX 32767 BYTES
        V2       VARCHAR2(20000); -- ACT_NUMERO
        V3       VARCHAR2(20000); -- ACT_ORIGEN
        V4       VARCHAR2(20000); -- ACT_CODIGO_ACTIVIDAD
        V5       VARCHAR2(20000); -- ACT_DESCRIPCION
        V6       VARCHAR2(20000); -- ACT_MINIMO1
        V7       VARCHAR2(20000); -- ACT_MINIMO2
        V8       VARCHAR2(20000); -- ACT_MINIMO3
        V9       VARCHAR2(20000); -- ACT_ALICUOTA1
        V10      VARCHAR2(20000); -- ACT_ALICUOTA2
        V11      VARCHAR2(20000); -- ACT_ALICUOTA3
        V12      VARCHAR2(20000); -- EST_CODIGO
        SQLSTMT  VARCHAR2(20000);
        ACTIVIDADES_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW BOOLEAN := TRUE;
        
        BEGIN
        ACTIVIDADES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'ACTIVIDADES.CSV', 'R');

        LOOP
            BEGIN
            UTL_FILE.GET_LINE(ACTIVIDADES_FILE, V1);

            IF FIRST_ROW THEN
                FIRST_ROW := FALSE;
                CONTINUE;
            END IF;

            V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1);  -- ACT_NUMERO
            V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2);  -- ACT_ORIGEN
            V4 := REGEXP_SUBSTR(V1, '[^,]+', 1, 3);  -- ACT_CODIGO_ACTIVIDAD
            V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4);  -- ACT_DESCRIPCION
            V6 := REGEXP_SUBSTR(V1, '[^,]+', 1, 5);  -- ACT_MINIMO1
            V7 := REGEXP_SUBSTR(V1, '[^,]+', 1, 6);  -- ACT_MINIMO2
            V8 := REGEXP_SUBSTR(V1, '[^,]+', 1, 7);  -- ACT_MINIMO3
            V9 := REGEXP_SUBSTR(V1, '[^,]+', 1, 8);  -- ACT_ALICUOTA1
            V10 := REGEXP_SUBSTR(V1, '[^,]+', 1, 9); -- ACT_ALICUOTA2
            V11 := REGEXP_SUBSTR(V1, '[^,]+', 1, 10); -- ACT_ALICUOTA3
            V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11); -- EST_CODIGO

            SQLSTMT := 'INSERT INTO ACTIVIDADES (ACT_NUMERO, ACT_ORIGEN, ACT_CODIGO_ACTIVIDAD, ACT_DESCRIPCION, ' ||
                        'ACT_MINIMO1, ACT_MINIMO2, ACT_MINIMO3, ACT_ALICUOTA1, ACT_ALICUOTA2, ACT_ALICUOTA3, EST_CODIGO) ' ||
                        'VALUES (' || V2 || ', ''' || V3 || ''', ' || V4 || ', ''' || V5 || ''', ' || 
                        'TO_NUMBER(''' || V6 || '''), TO_NUMBER(''' || V7 || '''), TO_NUMBER(''' || V8 || '''), ' || 
                        'TO_NUMBER(''' || V9 || '''), TO_NUMBER(''' || V10 || '''), TO_NUMBER(''' || V11 || '''), ''' || 
                        V12 || ''')';

            EXECUTE IMMEDIATE SQLSTMT;

            EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT; 
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
            END;
        END LOOP;

        UTL_FILE.FCLOSE(ACTIVIDADES_FILE);
        END;
        
        /* CARGA DE MARCAS */

        DECLARE
            V1              VARCHAR2(20000); 
            V2              NUMBER(10);        -- MAR_NUMERO
            V3              VARCHAR2(60);      -- MAR_NOMBRE
            V4              DATE;              -- MAR_FECHA_ALTA
            V5              VARCHAR2(3);       -- EST_CODIGO
            SQLSTMT         VARCHAR2(20000);
            MARCAS_FILE     UTL_FILE.FILE_TYPE;
            FIRST_ROW       BOOLEAN := TRUE;  
        BEGIN
            MARCAS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'MARCAS.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(MARCAS_FILE, V1);
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- MAR_NUMERO
                    V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));               -- MAR_NOMBRE
                    V4 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)), 'DD/MM/YYYY HH24:MI:SS');  -- Cuidado con el formato de fecha
                    V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));               -- EST_CODIGO

                    SQLSTMT := 'INSERT INTO MARCAS (MAR_NUMERO, MAR_NOMBRE, MAR_FECHA_ALTA, EST_CODIGO) ' ||
                            'VALUES (:1, :2, :3, :4)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(MARCAS_FILE);
        END;
        
        /* CARGA DE SERVICIOS_RUTAS */

        DECLARE
                    V1              VARCHAR2(20000); 
                    V2              NUMBER(10);        -- SRU_NUMERO
                    V3              VARCHAR2(30);      -- SRU_DESCRIPCION
                    V4              VARCHAR2(5);            -- SRU_DESCRIPCION_CORTA
                    V5              VARCHAR2(1);        -- EST_CODIGO
                    V6              VARCHAR2(4);        -- SRV_CODIGO
                    SQLSTMT         VARCHAR2(20000);
                    SRV_RUTAS_FILE     UTL_FILE.FILE_TYPE;
                    FIRST_ROW       BOOLEAN := TRUE;  
                BEGIN
                    SRV_RUTAS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'RUTAS.CSV', 'R');

                    LOOP
                        BEGIN
                            UTL_FILE.GET_LINE(SRV_RUTAS_FILE, V1);
                            
                            IF FIRST_ROW THEN
                                FIRST_ROW := FALSE;
                                CONTINUE;
                            END IF;

                            V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- SRU_NUMERO
                            V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));               -- SRU_DESCRIPCION
                            V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));               -- SRU_DESCRIPCION_CORTA
                            V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));               -- EST_CODIGO
                            V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5));               -- SRV_CODIGO

                            SQLSTMT := 'INSERT INTO SERVICIOS_RUTAS (SRU_NUMERO, SRU_DESCRIPCION, SRU_DESCRIPCION_CORTA, EST_CODIGO, SRV_CODIGO) ' ||
                                    'VALUES (:1, :2, :3, :4, :5)';

                            EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6;

                        EXCEPTION
                            WHEN NO_DATA_FOUND THEN
                                EXIT;
                            WHEN OTHERS THEN
                                DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        END;
                    END LOOP;

                    UTL_FILE.FCLOSE(SRV_RUTAS_FILE);
                END;
                
     /* CARGA DE TIPOS_CONEXIONES_SERVICIOS */

        DECLARE
        V1       VARCHAR2(20000); 
        V2       VARCHAR2(3);     -- TCS_CODIGO
        V3       VARCHAR2(25);    -- TCS_DESCRIPCION
        V4       VARCHAR2(10);    -- TCS_DESCRIPCION_CORTA
        V5       VARCHAR2(4);     -- SRV_CODIGO
        V6       VARCHAR2(1);     -- EST_CODIGO
        SQLSTMT  VARCHAR2(20000);
        TCS_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW BOOLEAN := TRUE;
            BEGIN

                TCS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'TCONEXION.CSV', 'R');

                LOOP
                    BEGIN
                        UTL_FILE.GET_LINE(TCS_FILE, V1);

                        IF FIRST_ROW THEN
                            FIRST_ROW := FALSE;
                            CONTINUE;
                        END IF;

                        V2 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1));  -- TCS_CODIGO
                        V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));  -- TCS_DESCRIPCION
                        V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));  -- TCS_DESCRIPCION_CORTA
                        V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));  -- SRV_CODIGO
                        V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5));  -- EST_CODIGO

                        SQLSTMT := 'INSERT INTO TIPOS_CONEXIONES_SERVICIOS (TCS_CODIGO, TCS_DESCRIPCION, TCS_DESCRIPCION_CORTA, SRV_CODIGO, EST_CODIGO) ' ||
                                'VALUES (:1, :2, :3, :4, :5)';
                        EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6;

                    EXCEPTION
                        WHEN NO_DATA_FOUND THEN
                            EXIT;  -- Sale del bucle si no hay m�s datos
                        WHEN OTHERS THEN
                            -- Imprime el error en caso de fallo
                            DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                    END;
                END LOOP;

                UTL_FILE.FCLOSE(TCS_FILE);
            END;
            
     /* CARGA DE DISTRITOS */

        DECLARE
            V1        VARCHAR2(20000); -- L�nea completa del archivo
            V2        NUMBER;          -- dis_numero
            V3        VARCHAR2(25);    -- dis_descripcion
            V4        VARCHAR2(1);     -- est_codigo
            SQLSTMT   VARCHAR2(20000);
            DISTRITOS_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW BOOLEAN := TRUE;
        BEGIN

            DISTRITOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'DISTRITOS.CSV', 'R');  

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(DISTRITOS_FILE, V1);  
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    
                    V2 := TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1), '999999999999999'); -- dis_numero
                    V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));             -- dis_descripcion
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));             -- est_codigo

                    SQLSTMT := 'INSERT INTO DISTRITOS (dis_numero, dis_descripcion, est_codigo) ' ||
                                'VALUES (:1, :2, :3)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;
            UTL_FILE.FCLOSE(DISTRITOS_FILE);
        END;
        
     /* CARGA DE SERVICIOS_CATEGORIAS */

        DECLARE
        V1       VARCHAR2(20000); -- L�nea completa del archivo
        V2       NUMBER;          -- SCA_NUMERO
        V3       VARCHAR2(50);    -- SCA_DESCRIPCION
        V4       VARCHAR2(10);    -- SCA_DESCRIPCION_CORTA
        V5       VARCHAR2(4);     -- SRV_CODIGO
        V6       VARCHAR2(1);     -- EST_CODIGO
        SQLSTMT  VARCHAR2(20000);
        SERVICIOS_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW BOOLEAN := TRUE;
        BEGIN
        SERVICIOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CATSERV.CSV', 'R');

        LOOP
            BEGIN
            UTL_FILE.GET_LINE(SERVICIOS_FILE, V1);

            IF FIRST_ROW THEN
                FIRST_ROW := FALSE;
                CONTINUE;
            END IF;

            V2 := TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1), '9999999999'); -- SCA_NUMERO
            V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));      -- SCA_DESCRIPCION
            V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));      -- SCA_DESCRIPCION_CORTA
            V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));      -- SRV_CODIGO
            V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5));      -- EST_CODIGO

            
            SQLSTMT := 'INSERT INTO SERVICIOS_CATEGORIAS (SCA_NUMERO, SCA_DESCRIPCION, SCA_DESCRIPCION_CORTA, SRV_CODIGO, EST_CODIGO) ' ||
                        'VALUES (:1, :2, :3, :4, :5)';

            EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6;

            EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT; 
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
            END;
        END LOOP;

        UTL_FILE.FCLOSE(SERVICIOS_FILE);  -- Cierra el archivo CSV
        END;
        
     /* SERVICIOS_CIRCUITOS_POSTALES */

        DECLARE
            V1              VARCHAR2(20000); 
            V2              NUMBER(10);        -- SCP_NUMERO
            V3              VARCHAR2(10);      -- SCP_CODIGO
            V4              VARCHAR2(20);      -- SCP_DESCRIPCION_CORTA
            V5              VARCHAR2(60);      -- SCP_DESCRIPCION
            V6              VARCHAR2(4);       -- EST_CODIGO
            V7              VARCHAR2(4);       -- SRV_CODIGO
            SQLSTMT         VARCHAR2(20000);
            CSV_FILE        UTL_FILE.FILE_TYPE;
            FIRST_ROW       BOOLEAN := TRUE;  
        BEGIN
            CSV_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CIRC_POSTALES.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(CSV_FILE, V1);
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- SCP_NUMERO
                    V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));             -- SCP_CODIGO
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));             -- SCP_DESCRIPCION_CORTA
                    V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));             -- SCP_DESCRIPCION
                    V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5));             -- EST_CODIGO
                    V7 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6));             -- SRV_CODIGO

                    SQLSTMT := 'INSERT INTO SERVICIOS_CIRCUITOS_POSTALES (SCP_NUMERO, SCP_CODIGO, SCP_DESCRIPCION_CORTA, SCP_DESCRIPCION, EST_CODIGO, SRV_CODIGO) ' ||
                            'VALUES (:1, :2, :3, :4, :5, :6)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(CSV_FILE);
        END;
        
    /* CARGA DE MEDIDORES_MODELOS */

        DECLARE
            V1              VARCHAR2(20000);
            V2              NUMBER(4);         -- MMO_CODIGO
            V3              VARCHAR2(30);      -- MMO_DESCRIPCION
            V4              VARCHAR2(10);      -- MMO_DESCRIPCION_CORTA
            V5              NUMBER(5);         -- MMO_DIGITOS
            V6              NUMBER(5);         -- MMO_DECIMALES
            V7              NUMBER(5);         -- MMO_CANT_HILOS
            V8              NUMBER(6);         -- MMO_KW_VUELTAS
            V9              VARCHAR2(15);      -- MMO_AMPERAJE
            V10             NUMBER(5);         -- MMO_CLASE
            V11             VARCHAR2(3);       -- MMO_TIPO_CONTADOR
            V12             VARCHAR2(3);       -- TCS_CODIGO
            V13             NUMBER(8);         -- FAB_NUMERO
            V14             NUMBER(6);         -- TME_CODIGO
            V15             NUMBER(5);         -- USR_NUMERO
            V16             DATE;              -- MMO_FECHA_CARGA
            V17             VARCHAR2(1);       -- EST_CODIGO
            SQLSTMT         VARCHAR2(20000);
            MEDIDORES_FILE  UTL_FILE.FILE_TYPE;
            FIRST_ROW       BOOLEAN := TRUE;
        BEGIN
            MEDIDORES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'MEDIDORES_MOD.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(MEDIDORES_FILE, V1);
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- MMO_CODIGO
                    V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));               -- MMO_DESCRIPCION
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));               -- MMO_DESCRIPCION_CORTA
                    V5 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)) ELSE NULL END;  -- MMO_DIGITOS
                    V6 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5)) ELSE NULL END;  -- MMO_DECIMALES
                    V7 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6)) ELSE NULL END;  -- MMO_CANT_HILOS
                    V8 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)) ELSE NULL END;  -- MMO_KW_VUELTAS
                    V9 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8));               -- MMO_AMPERAJE
                    V10 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) ELSE NULL END;  -- MMO_CLASE
                    V11 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10));             -- MMO_TIPO_CONTADOR
                    V12 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11));             -- TCS_CODIGO
                    V13 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12)) ELSE NULL END; -- FAB_NUMERO
                    V14 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13)) ELSE NULL END; -- TME_CODIGO
                    V15 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14)) ELSE NULL END; -- USR_NUMERO
                    -- Convertir la fecha usando el formato: 'DD/MM/YYYY HH24:MI:SS'
                    V16 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 15)), 'DD/MM/YYYY HH24:MI:SS');  -- MMO_FECHA_CARGA
                    V17 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16));             -- EST_CODIGO

                    SQLSTMT := 'INSERT INTO MEDIDORES_MODELOS (MMO_CODIGO, MMO_DESCRIPCION, MMO_DESCRIPCION_CORTA, MMO_DIGITOS, MMO_DECIMALES, MMO_CANT_HILOS, ' ||
                            'MMO_KW_VUELTAS, MMO_AMPERAJE, MMO_CLASE, MMO_TIPO_CONTADOR, TCS_CODIGO, FAB_NUMERO, TME_CODIGO, USR_NUMERO, MMO_FECHA_CARGA, EST_CODIGO) ' ||
                            'VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, :15, :16)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, V16, V17;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error al procesar la l�nea: ' || V1);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(MEDIDORES_FILE);
        END;

    /* CARGA DE PROVINCIAS */

        DECLARE
            V1           VARCHAR2(20000); -- L�nea completa del archivo
            V2           VARCHAR2(3);     -- PAI_CODIGO
            V3           VARCHAR2(3);     -- PRV_CODIGO
            V4           VARCHAR2(30);    -- PRV_DESCRIPCION
            SQLSTMT      VARCHAR2(20000);
            PROVINCIAS_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW    BOOLEAN := TRUE;
        BEGIN
            PROVINCIAS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'PROVINCIAS.CSV', 'R');  

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(PROVINCIAS_FILE, V1);  
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)); -- PAI_CODIGO
                    V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2)); -- PRV_CODIGO
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)); -- PRV_DESCRIPCION

                    SQLSTMT := 'INSERT INTO PROVINCIAS (PAI_CODIGO, PRV_CODIGO, PRV_DESCRIPCION) ' ||
                            'VALUES (:1, :2, :3)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(PROVINCIAS_FILE);
        END;
    
    /* CARGA DE LOCALIDADES */

        DECLARE
            V1        VARCHAR2(20000); 
            V2        VARCHAR2(3);     -- PRV_CODIGO
            V3        NUMBER;          -- LOC_NUMERO
            V4        VARCHAR2(40);    -- LOC_DESCRIPCION
            V5        VARCHAR2(2);     -- TLO_CODIGO
            SQLSTMT   VARCHAR2(20000);
            LOCALIDADES_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW BOOLEAN := TRUE;
        BEGIN
            -- REVISAR EL DIRECTORIO
            LOCALIDADES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'LOCALIDAD.CSV', 'R');  

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(LOCALIDADES_FILE, V1);  
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)); -- PRV_CODIGO
                    V2 := CASE WHEN V2 = '' THEN NULL ELSE V2 END;
                    V3 := TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));          -- LOC_NUMERO
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)); -- LOC_DESCRIPCION
                    V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)); -- TLO_CODIGO

                    SQLSTMT := 'INSERT INTO LOCALIDADES (PRV_CODIGO, LOC_NUMERO, LOC_DESCRIPCION, TLO_CODIGO) ' ||
                            'VALUES (:1, :2, :3, :4)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            
            UTL_FILE.FCLOSE(LOCALIDADES_FILE);
        END;
    
    /* CARGA DE CALLES_LOCALIDADES */
    DECLARE
    V1  VARCHAR2(4000);
    V2  NUMBER;         -- CAL_NUMERO
    V3  VARCHAR2(200);  -- CAL_DESCRIPCION
    V4 VARCHAR(200); -- LOC_NUMERO
    
    SQLSTMT VARCHAR2(20000);
    CALLES_FILE UTL_FILE.FILE_TYPE;
    FIRST_ROW BOOLEAN := TRUE;

        BEGIN
            CALLES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CALLES_LOC.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(CALLES_FILE, V1);

                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1); -- CAL_NUMERO
                    V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- CAL_DESCRIPCION
                    V4 := REGEXP_SUBSTR(V1, '[^,]+', 1, 3); -- LOC_NUMERO
                    
                SQLSTMT := 'INSERT INTO TEST_DB.CALLES_LOCALIDADES (CAL_NUMERO, CAL_DESCRIPCION, LOC_NUMERO) ' ||
                                    'VALUES (:1, :2, :3)';
                        EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4;
                        
        EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('Valor extra�do: ' || V2);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(CALLES_FILE);

        END;
        
    /* CARGA DE CODIGOS_POSTALES_LOCALIDADES */

        DECLARE
            V1       VARCHAR2(20000); -- L�nea completa del archivo
            V2       NUMBER;          -- CPL_NUMERO
            V3       VARCHAR2(25);    -- CPL_DESCRIPCION
            V4       VARCHAR2(8);     -- CPL_CODIGO_POSTAL
            V5       NUMBER;          -- LOC_NUMERO
            SQLSTMT  VARCHAR2(20000);
            CODIGOS_POSTALES_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW BOOLEAN := TRUE; 
        BEGIN
            CODIGOS_POSTALES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CODPOSTAL.CSV', 'R'); 

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(CODIGOS_POSTALES_FILE, V1);  
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                   
                    V2 := TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1), '999999999999999'); -- CPL_NUMERO
                    V3 := TRIM(BOTH '' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));      -- CPL_DESCRIPCION
                    V3 := CASE WHEN V3 = '' THEN NULL ELSE V3 END; -- MANEJO DE NULOS EN UNA COLUMNA.
                    V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));     -- CPL_CODIGO_POSTAL
                    V5 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4);
                    V5 := CASE WHEN V5 IS NULL OR V5 = '' THEN NULL ELSE TO_NUMBER(V5) END;

                    
                    SQLSTMT := 'INSERT INTO CODIGOS_POSTALES_LOCALIDADES (CPL_NUMERO, CPL_DESCRIPCION, CPL_CODIGO_POSTAL, LOC_NUMERO) ' ||
                                'VALUES (:1, :2, :3, :4)';

                    
                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(CODIGOS_POSTALES_FILE);
        END;
    
    
    DECLARE
    V1              VARCHAR2(20000); 
    V2              NUMBER(5);         -- REP_NUMERO
    V3              VARCHAR2(10);      -- REP_CODIGO
    V4              VARCHAR2(50);      -- REP_DESCRIPCION
    V5              VARCHAR2(3);       -- PRV_CODIGO
    V6              VARCHAR2(3);       -- PAI_CODIGO
    V7              VARCHAR2(1);       -- REP_ORIGEN
    SQLSTMT         VARCHAR2(20000);
    REP_FILE        UTL_FILE.FILE_TYPE;
    FIRST_ROW       BOOLEAN := TRUE;  
    BEGIN
    -- Abre el archivo CSV
    REP_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'PERCEPCIONES_REGLAMENTACIONES.CSV', 'R');

    LOOP
        BEGIN
            -- Lee una l�nea del archivo
            UTL_FILE.GET_LINE(REP_FILE, V1);
            
            -- Salta la primera fila (cabecera)
            IF FIRST_ROW THEN
                FIRST_ROW := FALSE;
                CONTINUE;
            END IF;

            -- Extrae las columnas del CSV usando REGEXP_SUBSTR
            V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- REP_NUMERO
            V3 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2));               -- REP_CODIGO
            V4 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3));               -- REP_DESCRIPCION
            V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4));               -- PRV_CODIGO
            V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5));               -- PAI_CODIGO
            V7 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6));               -- REP_ORIGEN

            -- Crea el comando SQL para insertar los datos en la tabla
            SQLSTMT := 'INSERT INTO PERCEPCIONES_REGLAMENTACIONES (REP_NUMERO, REP_CODIGO, REP_DESCRIPCION, PRV_CODIGO, PAI_CODIGO, REP_ORIGEN) ' ||
                        'VALUES (:1, :2, :3, :4, :5, :6)';

            -- Ejecuta el comando SQL
            EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT;
            WHEN OTHERS THEN
                -- Maneja errores en la l�nea actual
                DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
        END;
    END LOOP;

    -- Cierra el archivo
    UTL_FILE.FCLOSE(REP_FILE);
    END;

    /* CARGA DE CONCEPTOS */
        DECLARE
            V1   VARCHAR2(20000);
            V2   NUMBER(15); -- CPT_NUMERO
            V3   VARCHAR2(20); -- CPT_CODIGO
            V4   NUMBER(20); -- CPT_CODIGO_BARRA
            V5   VARCHAR2(200); -- CPT_DESCRIPCION
            V6   VARCHAR2(200); -- CPT_DESCRIPCION_CORTA
            V7   VARCHAR2(20); -- CPT_CONTROLA_STOCK
            V8   VARCHAR2(20); -- CPT_FRACCIONADO
            V9   NUMBER(15); -- CPT_CODIGO_PADRE
            V10  NUMBER(15); -- CPT_FRACCIONA_POR
            V11  VARCHAR2(200); -- CPT_MEDIBLE
            V12  VARCHAR2(200); -- CPT_FABRICADO
            V13  VARCHAR(200); -- CPT_PESO
            V14  VARCHAR(200); -- CPT_ANCHO
            V15  VARCHAR(200); -- CPT_LARGO
            V16  VARCHAR(200); -- CPT_PROFUNDIDAD
            V17  VARCHAR(200); -- CPT_STOCK_MINIMO
            V18  VARCHAR(200); -- CPT_STOCK_MAXIMO
            V19  VARCHAR(200); -- CPT_STOCK_REPOSICION
            V20  VARCHAR2(20); -- TIC_CODIGO
            V21  NUMBER(7); -- CUM_CODIGO
            V22  VARCHAR2(20); -- EST_CODIGO
            V23  VARCHAR2(20); -- TGC_CODIGO
            V24  VARCHAR2(20); -- CPT_MODIFICABLE_EN_CBTE_IMPORT
            V25  VARCHAR2(20); -- CPT_MODIFICABLE_EN_CBTE_DESCRI
            V26  NUMBER(17); -- CPT_CODIGO_RECARGO
            V27  NUMBER(17); -- CPT_CODIGO_BONIFICACION
            V28  NUMBER(17); -- CPT_CODIGO_ENVASE_REP
            V29  VARCHAR2(20); -- CPT_CODIGO_QR
            V30  VARCHAR2(20); -- CPT_IMPUESTO
            V31  NUMBER(17); -- LEC_CODIGO
            V32  NUMBER(17); -- CPT_CODIGO_PLAN
            V33  VARCHAR2(20000); -- CPT_PERMITE_STOCK_NEGATIVO
            V34  NUMBER(17); -- MAR_NUMERO
            V35  VARCHAR2(20000); -- CPT_TRAZABILIDAD
            SQLSTMT  VARCHAR2(20000);
            CONCEPTOS_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW BOOLEAN := TRUE;
            
        BEGIN
            CONCEPTOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CONCEPTOS.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(CONCEPTOS_FILE, V1);

                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2  := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 1));  -- CPT_NUMERO
                    V3  := REGEXP_SUBSTR(V1, '[^,]+', 1, 2);  -- CPT_CODIGO
                    V3  := TRIM(BOTH '"' FROM V3);
                    V4  := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 3));
                    V4  := CASE WHEN V4 = 0 THEN NULL ELSE V4 END;  -- CPT_CODIGO_BARRA
                    V5  := REGEXP_SUBSTR(V1, '[^,]+', 1, 4);  -- CPT_DESCRIPCION
                    V5  := TRIM(BOTH '"' FROM V5);
                    V6  := REGEXP_SUBSTR(V1, '[^,]+', 1, 5);  -- CPT_DESCRIPCION_CORTA
                    V6  := TRIM(BOTH '"' FROM V6);
                    V7  := TRIM(REGEXP_SUBSTR(V1, '[^,]+', 1, 6));  -- CPT_CONTROLA_STOCK
                    V7  := TRIM(BOTH '"' FROM V7);
                    V8  := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7));  -- CPT_FRACCIONADO
                    V9  := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8) = '"0.0"' THEN 0 ELSE TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8)) END;  -- CPT_CODIGO_PADRE
                    V10 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9) = '"0.0"' THEN 0 ELSE TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) END;  -- CPT_FRACCIONA_POR
                    V11 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)); -- CPT_MEDIBLE
                    V12 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11)); -- CPT_FABRICADO
                    V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12); -- CPT_PESO
                    V13 := CASE WHEN V13 = '0.0000' OR V13 = '0.00' OR V13 = '0.000' THEN '0' ELSE V13 END;
                    V14 := REGEXP_SUBSTR(V1, '[^,]+', 1, 13); -- CPT_ANCHO
                    V14 := CASE WHEN V14 = '0.00' OR V14 = '0.00' OR V14 = '0.000' THEN '0' ELSE V14 END;
                    V15 := REGEXP_SUBSTR(V1, '[^,]+', 1, 14); -- CPT_LARGO
                    V15 := CASE WHEN V15 = '0.0000' OR V15 = '0.00' OR V15 = '0.000' THEN '0' ELSE V15 END;
                    V16 := REGEXP_SUBSTR(V1, '[^,]+', 1, 15); -- CPT_PROFUNDIDAD
                    V16 := CASE WHEN V16 = '0.0000' OR V16 = '0.00' OR V16 = '0.000' THEN '0' ELSE V16 END;
                    V17 := REGEXP_SUBSTR(V1, '[^,]+', 1, 16); -- CPT_STOCK_MINIMO
                    V17 := CASE WHEN V17 = '0.0000' OR V17 = '0.00' OR V17 = '0.000' THEN '0' ELSE V17 END;
                    V18 := REGEXP_SUBSTR(V1, '[^,]+', 1, 17); -- CPT_STOCK_MAXIMO
                    V18 := CASE WHEN V18 = '0.0000' OR V18 = '0.00' OR V18 = '0.000' THEN '0' ELSE V18 END;
                    V19 := REGEXP_SUBSTR(V1, '[^,]+', 1, 18); -- CPT_STOCK_REPOSICION
                    V19 := CASE WHEN V19 = '0.0000' OR V19 = '0.00' OR V19 = '0.000' THEN '0' ELSE V19 END;
                    V20 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 19));  -- TIC_CODIGO
                    V21 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 20));  -- CUM_CODIGO
                    V22 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 21));  -- EST_CODIGO
                    V23 := CASE 
                        WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22)) = '-' OR 
                                TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22)) IS NULL THEN NULL
                        ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22))
                    END; -- TGC_CODIGO
                    V24 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 23)); -- CPT_MODIFICABLE_EN_CBTE_IMPORT
                    V25 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 24)); -- CPT_MODIFICABLE_EN_CBTE_DESCRI
                    V26 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 25)); -- CPT_CODIGO_RECARGO
                    V26 := CASE WHEN V26 = 0 THEN NULL ELSE V26 END;
                    V27 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 26)); -- CPT_CODIGO_BONIFICACION
                    V27 := CASE WHEN V27 = 0 THEN NULL ELSE V27 END;
                    V28 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 27)); -- CPT_CODIGO_ENVASE_REP
                    V28 := CASE WHEN V28 = 0 THEN NULL ELSE V28 END;
                    V29 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 28)); -- CPT_CODIGO_QR
                    V30 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 29)); -- CPT_IMPUESTO
                    V31 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 30)); -- LEC_CODIGO
                    V31 := CASE WHEN V31 = 0 THEN NULL ELSE V31 END;
                    V32 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 31)); -- CPT_CODIGO_PLAN
                    V33 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 32)); -- CPT_PERMITE_STOCK_NEGATIVO
                    V34 := TO_NUMBER(REGEXP_SUBSTR(V1, '[^,]+', 1, 33)); -- MAR_NUMERO
                    V34  := CASE WHEN V34 = 0 THEN NULL ELSE V34 END;
                    V35 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 34)); -- CPT_TRAZABILIDAD
                    
                    -- Insertar los datos en la tabla CONCEPTOS
                    SQLSTMT := 'INSERT INTO CONCEPTOS (CPT_NUMERO, CPT_CODIGO, CPT_CODIGO_BARRA, CPT_DESCRIPCION, ' || 
                                'CPT_DESCRIPCION_CORTA, CPT_CONTROLA_STOCK, CPT_FRACCIONADO, CPT_CODIGO_PADRE, ' || 
                                'CPT_FRACCIONA_POR, CPT_MEDIBLE, CPT_FABRICADO, CPT_PESO, CPT_ANCHO, CPT_LARGO, ' || 
                                'CPT_PROFUNDIDAD, CPT_STOCK_MINIMO, CPT_STOCK_MAXIMO, CPT_STOCK_REPOSICION, TIC_CODIGO, ' || 
                                'CUM_CODIGO, EST_CODIGO, TGC_CODIGO, CPT_MODIFICABLE_EN_CBTE_IMPORT, CPT_MODIFICABLE_EN_CBTE_DESCRI, ' || 
                                'CPT_CODIGO_RECARGO, CPT_CODIGO_BONIFICACION, CPT_CODIGO_ENVASE_REP, CPT_CODIGO_QR, CPT_IMPUESTO, ' || 
                                'LEC_CODIGO, CPT_CODIGO_PLAN, CPT_PERMITE_STOCK_NEGATIVO, MAR_NUMERO, CPT_TRAZABILIDAD) ' || 
                                'VALUES (:V2, :V3, :V4, :V5, :V6, :V7, :V8, :V9, :V10, :V11, :V12, :V13, :V14, ' || 
                                ':V15, :V16, :V17, :V18, :V19, :V20, :V21, :V22, :V23, :V24, :V25, :V26, :V27, :V28, ' || 
                                ':V29, :V30, :V31, :V32, :V33, :V34, :V35)';
                    
                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, 
                                                V16, V17, V18, V19, V20, V21, V22, V23, V24, V25, V26, V27, 
                                                V28, V29, V30, V31, V32, V33, V34, V35;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                END;
            END LOOP;

            UTL_FILE.FCLOSE(CONCEPTOS_FILE);
        END;
    
    /* EMPRESAS */

        DECLARE
            V1  VARCHAR2(10000);
            V2  VARCHAR(100);      -- EMP_NUMERO
            V3  VARCHAR2(200);     -- EMP_RAZON_SOCIAL
            V4  VARCHAR(200);      -- EMP_DENOMINACION_COMERCIAL
            V5  VARCHAR(100);      -- EMP_CUIT
            V6  VARCHAR(3);        -- TIV_CODIGO
            V7  VARCHAR(100);      -- FECHA_ALTA_PRO
            V8  VARCHAR(100);      -- FECHA_BAJA_PRO
            V9  VARCHAR(4000);     -- EMP_OBSERVACION
            V10 VARCHAR2(80);      -- EMP_TITULAR_CHEQUES
            V11 VARCHAR2(1);       -- EMP_PROPIA
            V12 VARCHAR2(1);       -- EMP_PROVEEDOR
            V13 VARCHAR2(1);       -- EMP_CLIENTE
            V14 VARCHAR2(80);      -- EMP_FECHA_ALTA_CLI
            V15 VARCHAR2(80);      -- EMP_FECHA_BAJA_CLI
            V16 VARCHAR2(1);       -- EMP_CATEGORIA_MONOTRIBUTO
            V17 VARCHAR2(3);       -- TID_CODIGO
            V18 VARCHAR2(11);      -- EMP_DOCUMENTO_NUMERO
            V19 VARCHAR2(100);     -- EMP_FECHA_ALTA
            V20 VARCHAR2(5);       -- USR_NUMERO_CARGA
            V21 VARCHAR2(30);      -- EMP_APELLIDOS
            V22 VARCHAR2(30);      -- EMP_NOMBRES
            V23 VARCHAR2(200);     -- EST_CODIGO_PRO
            V24 VARCHAR2(200);     -- EST_CODIGO_CLI
            V25 VARCHAR2(20);      -- EMP_LIMITE_CREDITO
            V26 VARCHAR2(20);      -- EST_CODIGO_CREDITO
            V27 VARCHAR2(100);     -- EMP_NUMERO_TRANSPORTE
            V28 VARCHAR2(50);      -- CTA_NUMERO
            V29 VARCHAR2(50);      -- EMP_FECHA_NACIMIENTO    
            V30 VARCHAR2(80);      -- PRS_NUMERO    
            V31 VARCHAR2(200);     -- EMP_DOMICILIO
            V32 VARCHAR2(20);      -- LOC_NUMERO   -- NUMERO
            V33 VARCHAR2(200);     -- EMP_TELEFONO
            V34 VARCHAR2(200);     -- EMP_EMAIL
            V35 VARCHAR2(200);     -- EMP_PROFESION
            V36 VARCHAR2(200);     -- IDCLIENTE  -- NUMERO
            V37 VARCHAR2(200);     -- EMP_INCUM_FISCAL_AFIP

            SQLSTMT      VARCHAR2(20000);
            EMPRESAS_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW    BOOLEAN := TRUE;
        BEGIN
            EMPRESAS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'EMPRESAS_NORMALIZADO.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(EMPRESAS_FILE, V1);

                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1); -- EMP_NUMERO
                    V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- EMP_RAZON_SOCIAL
                    V4 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3) END; -- EMP_DENOMINACION_COMERCIAL
                    V5 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4) END;  -- EMP_CUIT
                    V6 := REGEXP_SUBSTR(V1, '[^,]+', 1, 5); -- TIV_CODIGO
                    V7 := CASE 
                            WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 6) = '/  /       :  :' 
                            OR REGEXP_SUBSTR(V1, '[^,]+', 1, 6) = ' '
                            OR REGEXP_SUBSTR(V1, '[^,]+', 1, 6) IS NULL 
                            THEN TO_DATE('01-01-1977', 'DD-MM-YYYY') 
                            ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 6), 'DD/MM/YYYY HH24:MI:SS') 
                        END;  -- EMP_FECHA_ALTA_PRO
                    V8 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 7) = '/  /       :  :' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 7) = ' '
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 7) IS NULL 
                            THEN NULL 
                            ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 7), 'DD/MM/YYYY HH24:MI:SS') 
                        END;  -- EMP_FECHA_BAJA_PRO
                    V9  := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8); -- EMP_OBSERVACION
                    V10 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9); -- EMP_TITULAR_CHEQUES
                    V11 := REGEXP_SUBSTR(V1, '[^,]+', 1, 10); -- EMP_PROPIA
                    V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11); -- EMP_PROVEEDOR
                    V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12); -- EMP_CLIENTE
                    V14 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 13) = '/  /       :  :' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 13) = ' '
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 13) IS NULL 
                            THEN NULL 
                            ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 13), 'DD/MM/YYYY HH24:MI:SS') 
                        END;  -- EMP_FECHA_ALTA_CLI
                    V15 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 14) = '/  /       :  :' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 14) = ' '
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 14) IS NULL 
                            THEN NULL 
                            ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 14), 'DD/MM/YYYY HH24:MI:SS') 
                        END;  -- EMP_FECHA_BAJA_CLI
                    V16 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 15) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 15) 
                            END; -- EMP_CATEGORIA_MONOTRIBUTO
                    V17 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 16) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 16) 
                            END; -- TID_CODIGO
                    V18 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 17) = '0' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 17) 
                            END; -- EMP_DOCUMENTO_NUMERO
                    V19 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 18) = '/  /       :  :' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 18) = ' '
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 18) IS NULL 
                            THEN NULL 
                            ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 18), 'DD/MM/YYYY HH24:MI:SS') 
                        END;  -- EMP_FECHA_ALTA
                    V20 := REGEXP_SUBSTR(V1, '[^,]+', 1, 19); -- USR_NUMERO_CARGA
                    V21 := REGEXP_SUBSTR(V1, '[^,]+', 1, 20); -- EMP_APELLIDOS
                    V22 := REGEXP_SUBSTR(V1, '[^,]+', 1, 21); -- EMP_NOMBRES
                    V23 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 22) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 22) 
                            END; -- EST_CODIGO_PRO
                    V24 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 23) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 23) 
                            END; -- EST_CODIGO_CLI
                    V25 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 24) = '0.0' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 24) = '0.00' 
                                THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 24) 
                            END; -- EMP_LIMITE_CREDITO
                    V26 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 25) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 25) 
                            END; -- EST_CODIGO_CREDITO
                    V27 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 26) = '0' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 26) = '0.0' 
                                THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 26) 
                            END; -- EMP_NUMERO_TRANSPORTE
                    V28 := REGEXP_SUBSTR(V1, '[^,]+', 1, 27); -- CTA_NUMERO
                    V28 := CASE WHEN V28 = '0' THEN NULL ELSE V28 END;
                    V29 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 28) = '/  /' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 28) = ' ' 
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 28) = '0'
                                OR REGEXP_SUBSTR(V1, '[^,]+', 1, 28) IS NULL 
                                THEN NULL 
                                ELSE TO_DATE(REGEXP_SUBSTR(V1, '[^,]+', 1, 28), 'DD/MM/YYYY') 
                            END; -- EMP_FECHA_NACIMIENTO
                    V30 := REGEXP_SUBSTR(V1, '[^,]+', 1, 29); -- PRS_NUMERO
                    V31 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 30) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 30) 
                            END; -- EMP_DOMICILIO
                    V32 := REGEXP_SUBSTR(V1, '[^,]+', 1, 31); -- LOC_NUMERO
                    V33 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 32) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 32) 
                            END; -- EMP_TELEFONO
                    V34 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 33) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 33) 
                            END; -- EMP_EMAIL
                    V35 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 34) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 34) 
                            END; -- EMP_PROFESION
                    V36 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1); -- IDCLIENTE
                    V37 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 36) = '-' THEN NULL 
                                ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 36) 
                            END; -- EMP_INCUM_FISCAL_AFIP
                            
                    -- Construir y ejecutar la sentencia SQL
                    SQLSTMT := 'INSERT INTO EMPRESAS (EMP_NUMERO, EMP_RAZON_SOCIAL, EMP_DENOMINACION_COMERCIAL,
                                EMP_CUIT, TIV_CODIGO, EMP_FECHA_ALTA_PRO, EMP_FECHA_BAJA_PRO, EMP_OBSERVACION,
                                EMP_TITULAR_CHEQUES, EMP_PROPIA, EMP_PROVEEDOR, EMP_CLIENTE, EMP_FECHA_ALTA_CLI, EMP_FECHA_BAJA_CLI,
                                EMP_CATEGORIA_MONOTRIBUTO, TID_CODIGO, EMP_DOCUMENTO_NUMERO, EMP_FECHA_ALTA, USR_NUMERO_CARGA, 
                                EMP_APELLIDOS, EMP_NOMBRES, EST_CODIGO_PRO, EST_CODIGO_CLI, EMP_LIMITE_CREDITO, EST_CODIGO_CREDITO,
                                EMP_NUMERO_TRANSPORTE, CTA_NUMERO, EMP_FECHA_NACIMIENTO, PRS_NUMERO, EMP_DOMICILIO, LOC_NUMERO, EMP_TELEFONO,
                                EMP_EMAIL, EMP_PROFESION, IDCLIENTE, EMP_INCUM_FISCAL_AFIP) ' ||
                            'VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, :15, :16,
                                    :17, :18, :19, :20, :21, :22, :23, :24, :25, :26, :27, :28, :29, :30, :31, :32,
                                    :33, :34, :35, :36)';
                    EXECUTE IMMEDIATE SQLSTMT 
                        USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, V16,
                            V17, V18, V19, V20, V21, V22, V23, V24, V25, V26, V27, V28, V29, V30, V31, V32,
                            V33, V34, V35, V36, V37;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V30);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(EMPRESAS_FILE);
        END;
        
    /* CARGA DE ACCIONISTAS */

        DECLARE
            V1              VARCHAR2(20000);
            V2              NUMBER(15);         -- ACC_NUMERO
            V3              DATE;      -- ACC_FECHA_ALTA
            V4              NUMBER(15);      -- DIS_NUMERO
            V5              DATE;         -- ACC_FECHA_BAJA
            V6              VARCHAR(1);         -- EST_CODIGO
            V7              NUMBER(15);         -- EMP_NUMERO
            SQLSTMT         VARCHAR2(20000);
            ACCIONISTAS_FILE  UTL_FILE.FILE_TYPE;
            FIRST_ROW       BOOLEAN := TRUE;
        BEGIN
            ACCIONISTAS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'ACCIONISTAS.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(ACCIONISTAS_FILE, V1);
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- ACC_NUMERO
                    V3 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2) IS NULL THEN NULL 
                                 ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2)), 'DD/MM/YYYY HH24:MI:SS') 
                                    END;  -- ACC_FECHA_ALTA 
                    V4 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) ELSE NULL END;  -- DIS_NUMERO
                    V5 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4) IS NULL THEN NULL 
                                    ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)), 'DD/MM/YYYY HH24:MI:SS') 
                                        END;  -- ACC_FECHA_BAJA
                    V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5)); -- EST_CODIGO
                    V7 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6) IS NOT NULL THEN TO_NUMBER(REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6)) ELSE NULL END;  -- EMP_NUMERO

                    SQLSTMT := 'INSERT INTO ACCIONISTAS (ACC_NUMERO, ACC_FECHA_ALTA, DIS_NUMERO, ACC_FECHA_BAJA, EST_CODIGO, EMP_NUMERO) ' ||
                    'VALUES (:1, :2, :3, :4, :5, :6)';


                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error al procesar la l�nea: ' || V1);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(ACCIONISTAS_FILE);
        END;
        
    /* CARGA DE FAMILIARES */

        DECLARE
            V1 VARCHAR2(2000);
            V2 VARCHAR2(200); -- FAM_NUMERO
            V3 VARCHAR2(200); -- FAM_APELLIDO
            V4 VARCHAR2(200); -- FAM_NOMBRE
            V5 VARCHAR2(200); -- FAM_ESTUDIA
            V6 DATE;          -- FAM_FECHA_NACIMIENTO
            V7 DATE;          -- FAM_FECHA_DEFUNCION
            V8 VARCHAR2(200); -- TID_CODIGO
            V9 VARCHAR2(200); -- FAM_DOCUMENTO_NUMERO
            V10 VARCHAR2(200);-- EST_CODIGO
            V11 VARCHAR2(15); -- FAM_SEXO
            V12 VARCHAR2(100); -- FAM_FECHA_CARGA
            V13 VARCHAR2(100); -- TAB_CODIGO
            V14 VARCHAR(100); -- FAM_CODIGO_REGISTRO
            V15 VARCHAR(10); -- FAM_PARENTESCO
            V16 VARCHAR(10); -- FAM_INCAPACITADO
            V17 VARCHAR(50); -- FAM_EMAIL
            V18 VARCHAR(50); -- FAM_TELEFONO
            V19 VARCHAR(60); -- FAM_DOMICILIO
            V20 VARCHAR(20); -- LOC_NUMERO
            SQLSTMT VARCHAR2(2000);
            FAMILIARES_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW BOOLEAN := TRUE;
        BEGIN
            -- Abrir el archivo
            FAMILIARES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'FAMILIARES_NORMALIZADO.CSV', 'R');

            LOOP
                BEGIN
                    -- Leer l�nea del archivo
                    UTL_FILE.GET_LINE(FAMILIARES_FILE, V1);

                    -- Omitir la primera fila (encabezados)
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    -- Extraer valores
                    V2 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1); -- FAM_NUMERO
                    V3 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2); -- FAM_APELLIDO
                    V4 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3); -- FAM_NOMBRE
                    V5 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4); -- FAM_ESTUDIA
                    V6 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5) IS NULL THEN NULL 
                                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5)), 'DD/MM/YYYY HH24:MI:SS') 
                                                    END;  -- FAM_FECHA_NACIMIENTO
                    V7 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6) = '/  /       :  :' THEN NULL 
                                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6)), 'DD/MM/YYYY HH24:MI:SS') 
                                                    END;  -- FAM_FECHA_DEFUNCION
                    V8 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7); -- TID_CODIGO
                    V9 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8); -- FAM_DOCUMENTO_NUMERO
                    V10 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9) END; -- EST_CODIGO
                    V11 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10); -- FAM_SEXO
                    V12 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) IS NULL THEN NULL 
                                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11)), 'DD/MM/YYYY HH24:MI:SS') 
                                                    END;  -- FAM_FECHA_CARGA
                    V13 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12); -- TAB_CODIGO
                    V14 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13); -- FAM_CODIGO_REGISTRO
                    V15 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14); -- FAM_PARENTESCO
                    V16 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 15); -- FAM_INCAPACITADO
                    V17 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16) END; -- FAM_EMAIL
                    V18 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 17)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 17) END; -- FAM_TELEFONO
                    V19 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18) END; -- FAM_DOMICILIO
                    V20 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 19)) = '0' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 19) END; -- LOC_NUMERO
                    -- Crear el SQL para insertar
                    SQLSTMT := 'INSERT INTO FAMILIARES (FAM_NUMERO, FAM_APELLIDO, FAM_NOMBRE, FAM_ESTUDIA, FAM_FECHA_NACIMIENTO,
                    FAM_FECHA_DEFUNCION, TID_CODIGO, FAM_DOCUMENTO_NUMERO, EST_CODIGO, FAM_SEXO, FAM_FECHA_CARGA, TAB_CODIGO, 
                    FAM_CODIGO_REGISTRO, FAM_PARENTESCO, FAM_INCAPACITADO, FAM_EMAIL, FAM_TELEFONO, FAM_DOMICILIO, LOC_NUMERO) 
                    VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, :15, :16, :17, :18, :19)';

                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, V16,
                    V17, V18, V19, V20;

                    EXCEPTION 
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V2);
                END;
            END LOOP;

                        -- Cerrar el archivo
                        UTL_FILE.FCLOSE(FAMILIARES_FILE);

        END;
        
    /* CARGA DE SUMINISTROS */
        DECLARE
        V1 VARCHAR2(20000); -- L�nea completa del CSV
        V2 VARCHAR2(20000); -- SUM_NUMERO
        V3 VARCHAR2(20000); -- SRV_CODIGO
        V4 VARCHAR2(20000); -- TCS_CODIGO
        V5 VARCHAR2(20000); -- SCA_NUMERO
        V6 VARCHAR2(20000); -- SUM_ORDEN_RUTA
        V7 VARCHAR2(20000); -- EMP_NUMERO
        V8 VARCHAR2(20000); -- SUM_FECHA_ALTA
        V9 VARCHAR2(20000); -- EST_CODIGO
        V10 VARCHAR2(20000); -- SUM_CONSUMO_ESTIMADO
        V11 VARCHAR2(20000); -- SUM_VOLTAJE
        V12 VARCHAR2(20000); -- SUM_CONEXION
        V13 VARCHAR2(20000); -- SUM_POTENCIA_L1
        V14 VARCHAR2(20000); -- SUM_POTENCIA_L2
        V15 VARCHAR2(20000); -- SUM_POTENCIA_L3
        V16 VARCHAR2(20000); -- SUM_PERMITE_CORTE
        V17 VARCHAR2(20000); -- SUM_MEDIDO
        V18 VARCHAR2(20000); -- SRU_NUMERO
        V19 VARCHAR2(20000); -- SZO_NUMERO
        V20 VARCHAR2(20000); -- SUM_PERMITE_FACTURACION
        V21 VARCHAR2(20000); -- SUM_FECHA_CARGA
        V22 VARCHAR2(20000); -- SUM_REGISTRADOR
        V23 VARCHAR2(20000); -- SUM_PERMITE_CORTE_FECHA_VENCE
        V24 VARCHAR2(20000); -- TIV_CODIGO
        V25 VARCHAR2(20000); -- SCP_NUMERO
        V26 VARCHAR2(20000); -- LEC_CODIGO_REGISTRADOR
        V27 VARCHAR2(20000); -- LEC_CODIGO_L1
        V28 VARCHAR2(20000); -- LEC_CODIGO_L2
        V29 VARCHAR2(20000); -- LEC_CODIGO_L3
        V30 VARCHAR2(20000); -- SUM_POTENCIA_MAXIMA
        V31 VARCHAR2(20000); -- LEC_CODIGO_PM
        V32 VARCHAR2(20000); -- IDSUMINISTRO
        V33 VARCHAR2(100); -- SUM_DOMICILIO_ALTERNATIVO
        V34 VARCHAR2(30); -- LOC_NUMERO_ALTERNATIVA

        SQLSTMT VARCHAR2(20000);
        SUMINISTROS_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW BOOLEAN := TRUE;

        BEGIN
        -- Abrir el archivo
        SUMINISTROS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'SUMINISTROS_ENESEP_NORMALIZADO.CSV', 'R');

                LOOP
                    BEGIN
                        UTL_FILE.GET_LINE(SUMINISTROS_FILE, V1);

                        -- Omitir la primera fila (encabezados)
                        IF FIRST_ROW THEN
                            FIRST_ROW := FALSE;
                            CONTINUE;
                        END IF;

                        -- Extraer valores como VARCHAR2
                        V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- SUM_NUMERO
                        V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- SRV_CODIGO
                        V4 := REGEXP_SUBSTR(V1, '[^,]+', 1, 3); -- TCS_CODIGO
                        V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4); -- SCA_NUMERO
                        V6 := REGEXP_SUBSTR(V1, '[^,]+', 1, 5); -- SUM_ORDEN_RUTA
                        V7 := REGEXP_SUBSTR(V1, '[^,]+', 1, 6); -- EMP_NUMERO
                        V8 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7) = '30/12/1899' THEN '01/01/1977'  
                                        ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)), 'DD/MM/YYYY HH24:MI:SS') 
                                            END;  -- SUM_FECHA_ALTA
                        V9 := REGEXP_SUBSTR(V1, '[^,]+', 1, 8); -- EST_CODIGO
                        V10 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 9)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 9)), '.', ',') END; -- SUM_CONSUMO_ESTIMADO
                        V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) END; -- SUM_VOLTAJE
                        V12 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) = '-' THEN NULL ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) END; -- SUM_CONEXION
                        V13 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 12)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 12)), '.', ',') END; -- SUM_POTENCIA_L1
                        V14 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 13)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 13)), '.', ',') END; -- SUM_POTENCIA_L2
                        V15 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 14)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 14)), '.', ',') END; -- SUM_POTENCIA_L3
                        V16 := REGEXP_SUBSTR(V1, '[^,]+', 1, 15); -- SUM_PERMITE_CORTE
                        V17 := REGEXP_SUBSTR(V1, '[^,]+', 1, 16); -- SUM_MEDIDO
                        V18 := REGEXP_SUBSTR(V1, '[^,]+', 1, 17); -- SRU_NUMERO
                        V19 := REGEXP_SUBSTR(V1, '[^,]+', 1, 18); -- SZO_NUMERO
                        V20 := REGEXP_SUBSTR(V1, '[^,]+', 1, 19); -- SUM_PERMITE_FACTURACION
                        V21 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 20) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 20) = '30/12/1899' THEN '01/01/1977' 
                                        ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 20)), 'DD/MM/YYYY HH24:MI:SS') 
                                            END;  -- SUM_FECHA_CARGA
                        V22 := REGEXP_SUBSTR(V1, '[^,]+', 1, 21); -- SUM_REGISTRADOR
                        V23 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22) IS NULL THEN NULL 
                                        ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 22)), 'DD/MM/YYYY HH24:MI:SS') 
                                            END;  -- SUM_FECHA_PERMITE_CORTE
                        V24 := REGEXP_SUBSTR(V1, '[^,]+', 1, 23); -- TIV_CODIGO
                        V25 := REGEXP_SUBSTR(V1, '[^,]+', 1, 24); -- SCP_NUMERO
                        V26 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 25)) = '0' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 25) END; -- LEC_CODIGO_REGISTRADOR
                        V27 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 26)) = '0' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 26) END; -- LEC_CODIGO_L1
                        V28 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 27)) = '0' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 27); -- LEC_CODIGO_L2
                        V29 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 28)) = '0' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 28); -- LEC_CODIGO_L3
                        V30 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 29)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 29)), '.', ',') END; -- SUM_POTENCIA_MAXIMA
                        V31 := REGEXP_SUBSTR(V1, '[^,]+', 1, 30);
                        V32 := REGEXP_SUBSTR(V1, '[^,]+', 1, 31);
                        V33 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 32)) = '-' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 32) END; -- SUM_DOMICILIO_ALTERNATIVO
                        V34 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 33)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 33) END; -- LOC_NUMERO_ALTERNATIVA

                        -- Crear el SQL para insertar con conversiones necesarias
                        SQLSTMT := 'INSERT INTO SUMINISTROS (SUM_NUMERO, SRV_CODIGO, TCS_CODIGO, SCA_NUMERO, SUM_ORDEN_RUTA, EMP_NUMERO, ' ||
                       'SUM_FECHA_ALTA, EST_CODIGO, SUM_CONSUMO_ESTIMADO, SUM_VOLTAJE, SUM_CONEXION, SUM_POTENCIA_L1, SUM_POTENCIA_L2, ' ||
                       'SUM_POTENCIA_L3, SUM_PERMITE_CORTE, SUM_MEDIDO, SRU_NUMERO, SZO_NUMERO, SUM_PERMITE_FACTURACION, ' ||
                       'SUM_FECHA_CARGA, SUM_REGISTRADOR, SUM_PERMITE_CORTE_FECHA_VENCE, TIV_CODIGO, SCP_NUMERO, ' ||
                       'LEC_CODIGO_REGISTRADOR, LEC_CODIGO_L1, LEC_CODIGO_L2, LEC_CODIGO_L3, SUM_POTENCIA_MAXIMA, ' ||
                       'LEC_CODIGO_PM, IDSUMINISTRO, SUM_DOMICILIO_ALTERNATIVO, LOC_NUMERO_ALTERNATIVA) ' ||
                       'VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, ' ||
                       ':15, :16, :17, :18, :19, :20, :19, :22, :23, :24, :25, :26, :27, :28, :29, :30, :31, :32, :33)';

                        EXECUTE IMMEDIATE SQLSTMT USING 
                        V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, 
                        V15, V16, V17, V18, V19, V20, V21, V22, V23, V24, V25, V26, 
                        V27, V28, V29, V30, V31, V32, V33, V34;

                    EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                    DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                    DBMS_OUTPUT.PUT_LINE('V1: ' || V30);
                    DBMS_OUTPUT.PUT_LINE('V1: ' || V32);
                    END;
                END LOOP;

                -- Cerrar el archivo
                UTL_FILE.FCLOSE(SUMINISTROS_FILE);

        END;

        /* CARGA DE SUMINISTROS_CONCEPTOS */

        DECLARE
            V1              VARCHAR2(20000);
            V2              VARCHAR(20);         -- SMC_NUMERO
            V3              VARCHAR(20);      -- SMC_FECHA_ALTA
            V4              VARCHAR(20);      -- SMC_FECHA_BAJA
            V5              VARCHAR(20);         -- EST_CODIGO
            V6              VARCHAR(20);         -- CPT_NUMERO
            V7              VARCHAR(20);         -- SUM_NUMERO
            V8              VARCHAR(20);         -- SMC_UNIDADES
            SQLSTMT         VARCHAR2(20000);
            SUMINISTROS_CONCEPTOS_FILE  UTL_FILE.FILE_TYPE;
            FIRST_ROW       BOOLEAN := TRUE;
        BEGIN
            SUMINISTROS_CONCEPTOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'SUM_CONCEPTOS_NORMALIZADO.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(SUMINISTROS_CONCEPTOS_FILE, V1);
                    
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := TO_NUMBER(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1)));  -- SMC_CODIGO
                    V3 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2) IS NULL THEN NULL 
                                 ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2)), 'DD/MM/YYYY') 
                                    END;  -- SMC_FECHA_ALTA 
                    V4 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3) = '/  /' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3) IS NULL THEN NULL 
                                    ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)), 'DD/MM/YYYY') 
                                        END;  -- SMC_FECHA_BAJA
                    
                    V5 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)); -- EST_CODIGO
                    V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5)); -- CPT_NUMERO
                    V7 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6)); -- SUM_NUMERO
                    V8 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)); -- SMC_UNIDADES

                    SQLSTMT := 'INSERT INTO SUMINISTROS_CONCEPTOS (SMC_NUMERO, SMC_FECHA_ALTA, SMC_FECHA_BAJA, EST_CODIGO, CPT_NUMERO, SUM_NUMERO,
                    SMC_UNIDADES) ' ||
                    'VALUES (:1, :2, :3, :4, :5, :6, :7)';


                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7, V8;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error al procesar la l�nea: ' || V1);
                END;
            END LOOP;

            UTL_FILE.FCLOSE(SUMINISTROS_CONCEPTOS_FILE);
        END;    
        
    /* CARGA DE COMPROBANTES */
    DECLARE
        V1 VARCHAR2(20000); -- L�nea completa del CSV
        V2 VARCHAR2(100); -- CBT_NUMERO
        V3 VARCHAR2(20); -- TCO_CODIGO
        V4 VARCHAR2(10); -- PVT_NUMERO
        V5 VARCHAR2(100); -- CBT_NUMERO_LEGAL
        V6 VARCHAR2(20); -- CBT_FECHA_CARGA
        V7 VARCHAR2(20); -- USR_CODIGO_CARGA
        V8 VARCHAR2(20); -- CBT_FECHA_EMISION
        V9 VARCHAR2(10); -- EJC_CODIGO
        V10 VARCHAR2(10); -- PEC_CODIGO
        V11 VARCHAR2(10); -- ACO_NUMERO
        V12 VARCHAR2(10); -- MON_CODIGO
        V13 VARCHAR2(100); -- PIV_CODIGO
        V14 VARCHAR2(2000); -- CBT_NOTAS
        V15 VARCHAR2(10); -- CBT_CANTIDAD_HOJAS
        V16 VARCHAR2(10); -- TIV_CODIGO
        V17 VARCHAR2(100); -- CBT_CUIT
        V18 VARCHAR2(100); -- CBT_RAZON_SOCIAL
        V19 VARCHAR(100); -- CBT_IMPORTE_GRAVADO_POR_IVA
        V20 VARCHAR(100); -- CBT_IMPORTE_NETO
        V21 VARCHAR(100); -- CBT_IMPORTE_BRUTO
        V22 VARCHAR(100); -- CBT_SALDO
        V23 VARCHAR(100); -- CBT_DOMICILIO
        V24 VARCHAR(100); -- EST_CODIGO
        V25 VARCHAR(100); -- EMP_NUMERO
        V26 VARCHAR(100); -- PRS_NUMERO
        V27 VARCHAR(100); -- LOC_NUMERO
        V28 VARCHAR(100); -- CBT_FECHA_IMPRESION
        V29 VARCHAR(100); -- USR_CODIGO_IMPRESION
        V30 VARCHAR(100); -- ACT_NUMERO_AFIP
        V31 VARCHAR(100); -- ACT_NUMERO_IIBB
        V32 VARCHAR(100); -- CBT_CUOTAS
        V33 VARCHAR(100); -- CBT_PERIODO
        V34 VARCHAR(100); -- SCA_NUMERO
        V35 VARCHAR(100); -- SCA_DESCRIPCION
        V36 VARCHAR(100); -- SRU_NUMERO
        V37 VARCHAR(100); -- SRU_DESCRIPCION
        V38 VARCHAR(100); -- TPC_CODIGO
        V39 VARCHAR(100); -- CBP_NUMERO
        V40 VARCHAR(100); -- TAI_CODIGO
        V41 VARCHAR(100); -- CBT_NUMERO_AUTORIZACION
        V42 VARCHAR(100); -- CBT_FECHA_VENC_AUTORIZACION
        V43 VARCHAR(100); -- USR_CODIGO_VENDEDOR
        V44 VARCHAR(100); -- CBT_DESCRIPCION_ENCABEZADO
        V45 VARCHAR(100); -- CBT_DESCRIPCION_PIE
        V46 VARCHAR(100); -- CDT_CODIGO
        V47 VARCHAR(100); -- SUM_NUMERO
        V48 VARCHAR(100); -- CAA_NUMERO_ORIGEN
        V49 VARCHAR(100); -- CAA_NUMERO_DESTINO
        V50 VARCHAR(100); -- CBT_NUMERO_ORIGEN
        V51 VARCHAR(100); -- CLP_NUMERO
        V52 VARCHAR(100); -- CBT_NUMERO_EXTERNO
        V53 VARCHAR(100); -- SCP_DESCRIPCION
        V54 VARCHAR(100); -- SCP_NUMERO
        


        SQLSTMT VARCHAR2(20000);
        COMPROBANTES_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW BOOLEAN := TRUE;

        BEGIN
        -- Abrir el archivo
        COMPROBANTES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'COMPROBANTES_NORMALIZADO.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(COMPROBANTES_FILE, V1);

                    -- Omitir la primera fila (encabezados)
                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    -- Extraer valores como VARCHAR2
                    V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- CBT_NUMERO
                    V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- TCO_CODIGO
                    V4 := CASE 
         WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) = '00001' THEN '00001'
         WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) = '00015' THEN '00015'
         WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) = '00016' THEN '00016'
         ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)) END;  -- PUNTOS_VENTAS
                    V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4); -- CBT_NUMERO_LEGAL
                    V6 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5)), 'DD/MM/YYYY'); -- CBT_FECHA_CARGA
                    V7 := REGEXP_SUBSTR(V1, '[^,]+', 1, 6); -- USR_CODIGO_CARGA
                    V8 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)), 'DD/MM/YYYY');  -- CBT_FECHA_EMISION
                    V9 := REGEXP_SUBSTR(V1, '[^,]+', 1, 8); -- EJC_CODIGO
                    V10 := REGEXP_SUBSTR(V1, '[^,]+', 1, 9); -- PEC_CODIGO
                    V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) END;  -- ACO_NUMERO
                    V12 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) END; -- MON_CODIGO
                    V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12); -- PIV_CODIGO
                    V14 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13) END; -- CBT_NOTAS
                    V15 := REGEXP_SUBSTR(V1, '[^,]+', 1, 14); -- CBT_CANTIDAD_HOJAS
                    V16 := REGEXP_SUBSTR(V1, '[^,]+', 1, 15); -- TIV_CODIGO
                    V17 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16) END; -- CBT_CUIT
                    V18 := REGEXP_SUBSTR(V1, '[^,]+', 1, 17); -- CBT_RAZON_SOCIAL
                    V19 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 18)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 18)), '.', ',') END; -- CBT_IMPORTE_GRAVADO_POR_IVA
                    V20 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 19)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 19)), '.', ',') END; -- CBT_IMPORTE_NETO
                    V21 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 20)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 20)), '.', ',') END; -- CBT_IMPORTE_BRUTO
                    V22 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 21)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 21)), '.', ',') END; -- CBT_SALDO
                    V23 := REGEXP_SUBSTR(V1, '[^,]+', 1, 22); -- CBT_DOMICILIO
                    V24 := REGEXP_SUBSTR(V1, '[^,]+', 1, 23); -- EST_CODIGO
                    V25 := REGEXP_SUBSTR(V1, '[^,]+', 1, 24); -- EMP_NUMERO
                    V26 := CASE WHEN REGEXP_SUBSTR(V1, '[^,]+', 1, 25) = '0' THEN '1'
                                    ELSE REGEXP_SUBSTR(V1, '[^,]+', 1, 25) 
                                END; -- PRS_NUMERO
                    V27 := REGEXP_SUBSTR(V1, '[^,]+', 1, 26); -- LOC_NUMERO
                    V28 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 27) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 27) IS NULL THEN NULL 
                                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 27)), 'DD/MM/YYYY HH24:MI:SS') END; -- CBT_FECHA_IMPRESION
                    V29 := REGEXP_SUBSTR(V1, '[^,]+', 1, 28); -- USR_CODIGO_IMPRESION
                    V30 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 29)) = '0' THEN NULL ELSE 
                        REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 29) END;-- ACT_NUMERO_AFIP
                    V31 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 30)) = '0' THEN NULL ELSE 
                        REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 30) END; -- ACT_NUMERO_IIBB
                    V32 := REGEXP_SUBSTR(V1, '[^,]+', 1, 31); -- CBT_CUOTAS
                    V33 := REGEXP_SUBSTR(V1, '[^,]+', 1, 32); -- CBT_PERIODO
                    V34 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 33)) = '0' THEN NULL ELSE 
                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 33) END; -- SCA_NUMERO
                    V35 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 34)) = '-' THEN NULL ELSE
                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 34) END; -- SCA_DESCRIPCION
                    V36 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 35)) = '0' THEN NULL ELSE 
                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 35) END; -- SRU_NUMERO
                    V37 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 36)) = '-' THEN NULL ELSE
                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 36) END; -- SRU_DESCRIPCION
                    V38 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 37)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 37) END; -- TPC_CODIGO
                    V39 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 38)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 38) END; -- CBP_NUMERO
                    V40 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 39)) = '0' THEN NULL ELSE 
                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 39) END; -- TAI_CODIGO
                    V41 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 40)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 40) END; -- CBT_NUMERO_AUTORIZACION
                    V42 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 41) = '/  /' THEN NULL
                                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 41)), 'DD/MM/YYYY HH24:MI:SS')  END; -- CBT_FECHA_VENC_AUTORIZACION
                    V43 := REGEXP_SUBSTR(V1, '[^,]+', 1, 42); --  USR_CODIGO_VENDEDOR
                    V44 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 43)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 43) END; -- CBT_DESCRIPCION_ENCABEZADO
                    V45 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 44)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 44) END; -- CBT_DESCRIPCION_PIE
                    V46 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 45)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 45) END; -- CDT_CODIGO
                    V47 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 46)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 46) END; -- SUM_NUMERO
                    V48 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 47)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 47) END; -- CAA_NUMERO_ORIGEN
                    V49 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 48)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 48) END; -- CAA_NUMERO_DESTINO
                    V50 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 49)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 49) END; -- CBT_NUMERO_ORIGEN
                    V51 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 50)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 50) END; -- CLP_NUMERO
                    V52 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 51)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 51) END; -- CBT_NUMERO_EXTERNO
                    V53 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 52)) = '-' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 52) END; -- SCP_DESCRIPCION
                    V54 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 53)) = '0' THEN NULL ELSE 
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 53) END; -- SCP_NUMERO
                    
                    
                    -- Crear el SQL para insertar con conversiones necesarias
                    SQLSTMT := 'INSERT INTO COMPROBANTES (CBT_NUMERO, TCO_CODIGO, PVT_NUMERO, CBT_NUMERO_LEGAL,
                    CBT_FECHA_CARGA, USR_CODIGO_CARGA, CBT_FECHA_EMISION, EJC_CODIGO, PEC_CODIGO, ACO_NUMERO,
                    MON_CODIGO, PIV_CODIGO, CBT_NOTAS, CBT_CANTIDAD_HOJAS, TIV_CODIGO, CBT_CUIT, CBT_RAZON_SOCIAL,
                    CBT_IMPORTE_GRAVADO_POR_IVA, CBT_IMPORTE_NETO, CBT_IMPORTE_BRUTO, CBT_SALDO, CBT_DOMICILIO, EST_CODIGO,
                    EMP_NUMERO, PRS_NUMERO, LOC_NUMERO, CBT_FECHA_IMPRESION, USR_CODIGO_IMPRESION, ACT_NUMERO_AFIP,
                    ACT_NUMERO_IIBB, CBT_CUOTAS, CBT_PERIODO, SCA_NUMERO, SCA_DESCRIPCION, SRU_NUMERO, SRU_DESCRIPCION,
                    TPC_CODIGO, CBP_NUMERO, TAI_CODIGO, CBT_NUMERO_AUTORIZACION, CBT_FECHA_VENC_AUTORIZACION, USR_CODIGO_VENDEDOR,
                    CBT_DESCRIPCION_ENCABEZADO, CBT_DESCRIPCION_PIE, CDT_CODIGO, SUM_NUMERO, CAA_NUMERO_ORIGEN, CAA_NUMERO_DESTINO,
                    CBT_NUMERO_ORIGEN, CLP_NUMERO, CBT_NUMERO_EXTERNO, SCP_DESCRIPCION, SCP_NUMERO) ' ||
                            'VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, :15, :16, :17, :18,
                            :19, :20, :21, :22, :23, :24, :25, :26, :27, :28, :29, :30, :31, :32, :33, :34, :35, :36,
                            :37, :38, :39, :40, :41, :42, :43, :44, :45, :46, :47, :48, :49, :50, :51, :52, :53)';
                            
                    EXECUTE IMMEDIATE SQLSTMT USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11,
                    V12, V13, V14, V15, V16, V17, V18, V19, V20, V21, V22, V23, V24, V25, V26, V27, V28, V29, V30, V31,
                    V32, V33, V34, V35, V36, V37, V38, V39, V40, V41, V42, V43, V44, V45, V46, V47, V48, V49, V50, V51,
                    V52, V53, V54;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('Valor: ' || V19 || ' Error: ' || SQLERRM);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(COMPROBANTES_FILE);

        END;
        
    /* CARGA DE COMPROBANTES_ITEMS */

        DECLARE
        V1  VARCHAR2(20000); -- L�nea completa del CSV
        V2  VARCHAR2(50);   -- CBT_NUMERO
        V3  VARCHAR2(10);    -- CIT_ORDEN
        V4  VARCHAR2(10);    -- CPT_NUMERO
        V5  VARCHAR2(2000);  -- CIT_DESCRIPCION
        V6  VARCHAR2(50);   -- CIT_PRECIO_ORIGINAL
        V7  VARCHAR2(50);   -- CIT_PRECIO_UNITARIO
        V8  VARCHAR2(50);   -- CIT_CANTIDAD
        V9  VARCHAR2(50);   -- CIT_IMPORTE_IVA
        V10 VARCHAR2(50);   -- CIT_IMPORTE_BONIF_REC
        V11 VARCHAR2(50);   -- CIT_IMPORTE
        V12 VARCHAR2(20);    -- CIT_FECHA
        V13 VARCHAR2(20);    -- CIT_FECHA_CARGA
        V14 VARCHAR2(50);   -- EST_CODIGO
        V15 VARCHAR2(200);   -- SEC_DESCRIPCION
        V16 VARCHAR2(50);   -- USR_NUMERO
        V17 VARCHAR2(2000);  -- CIT_DESCRIPCION_ADICIONAL
        V18 VARCHAR2(50);   -- CIT_SALDO
        V19 VARCHAR2(10);    -- CIT_TIPO
        V20 VARCHAR2(50);   -- CIT_SALDO_IMPORTE
        V21 VARCHAR2(50);   -- CIT_COSTEO_SALDO
        V22 VARCHAR2(50);   -- CIT_COSTEO_IMPORTE
        V23 VARCHAR2(50);   -- TRP_NUMERO


            SQLSTMT      VARCHAR2(20000);
            CITEMS_FILE UTL_FILE.FILE_TYPE;
            FIRST_ROW    BOOLEAN := TRUE;
        BEGIN
            CITEMS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'CITEMS_NORMALIZADO.CSV', 'R');

            LOOP
                BEGIN
                    UTL_FILE.GET_LINE(CITEMS_FILE, V1);

                    IF FIRST_ROW THEN
                        FIRST_ROW := FALSE;
                        CONTINUE;
                    END IF;

                    V2 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 1); -- CBT_NUMERO
                    V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- CIT_ORDEN
                    V4 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3); -- CPT_NUMERO
                    V5 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 4) END;  -- CIT_DESCRIPCION
                    V6 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)); -- CIT_PRECIO_ORIGINAL
                    V6 := REPLACE(V6, '.', ',');
                    V7 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 6)) = '0.0' THEN NULL
                    ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 6)), '.', ',') END; -- CIT_PRECIO_UNITARIO
                    V8 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)) = '0.0' THEN NULL
                    ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)), '.', ',') END; -- CIT_CANTIDAD
                    V9 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 8)) = '0.0' THEN NULL
                    ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 8)), '.', ',') END; -- CIT_IMPORTE_IVA
                    V10 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 9)) = '0.0' THEN NULL
                    ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 9)), '.', ',') END; -- CIT_IMPORTE_BONIF_REC
                    V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 10)) = '0.0' THEN NULL
                    ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 10)), '.', ',') END; -- CIT_IMPORTE
                    V12 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11) IS NULL THEN NULL 
                        ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 11)), 'DD/MM/YYYY HH24:MI:SS') END; -- CIT_FECHA
                                        
                    V13 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12) IS NULL THEN NULL 
                        ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 12)), 'DD/MM/YYYY HH24:MI:SS') END; -- CIT_FECHA_CARGA
                    
                    V14 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13) END;  -- EST_CODIGO
                    V15 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14) END;  -- SEC_DESCRIPCION
                    V16 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 15); -- USR_NUMERO
                    V17 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16)) = '-' THEN NULL ELSE
                                REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 16) END;  -- CIT_DESCRIPCION_ADICIONAL
                    V18 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 17)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 17)), '.', ',') END; -- CIT_SALDO
                    V19 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '-' THEN 'X' ELSE
                                            REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18) END;  -- CIT_TIPO
                    V20 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 19)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 19)), '.', ',') END; -- CIT_SALDO_IMPORTE
                    V21 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 20)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 20)), '.', ',') END; -- CIT_COSTEO_SALDO
                    V22 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 21)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 21)), '.', ',') END; -- CIT_COSTEO_IMPORTE
                    V23 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 22)) = '0' THEN NULL
                                ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 22)) END; -- TRP_NUMERO
                            
                    -- Construir y ejecutar la sentencia SQL
                    SQLSTMT := 'INSERT INTO COMPROBANTES_ITEMS (CBT_NUMERO, CIT_ORDEN, CPT_NUMERO, CIT_DESCRIPCION, 
                                CIT_PRECIO_ORIGINAL, CIT_PRECIO_UNITARIO, CIT_CANTIDAD, CIT_IMPORTE_IVA, CIT_IMPORTE_BONIF_REC, 
                                CIT_IMPORTE, CIT_FECHA, CIT_FECHA_CARGA, EST_CODIGO, SEC_DESCRIPCION, USR_NUMERO, 
                                CIT_DESCRIPCION_ADICIONAL, CIT_SALDO, CIT_TIPO, CIT_SALDO_IMPORTE, CIT_COSTEO_SALDO, 
                                CIT_COSTEO_IMPORTE, TRP_NUMERO) ' ||
                            'VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14, :15, 
                                    :16, :17, :18, :19, :20, :21, :22)';

                    EXECUTE IMMEDIATE SQLSTMT 
                        USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, V16, V17, V18, V19, 
                        V20, V21, V22, V23;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l�nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V7);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(CITEMS_FILE);
        END;
        
    /* CARGA DE MEDIDORES */

        DECLARE
        V1  VARCHAR2(20000); -- L?nea completa del CSV
        V2  VARCHAR2(50);   -- MED_NUMERO
        V3  VARCHAR2(50);   -- MED_NUMEROSERIE
        V4  VARCHAR2(50);   -- EMP_NUMERO_PROVEEDOR
        V5  VARCHAR2(10);   -- MED_DIGITOS
        V6  VARCHAR2(50);   -- EST_CODIGO
        V7  VARCHAR2(50);   -- MED_FACTOR_CALIB
        V8  VARCHAR2(50);   -- GIS_X
        V9  VARCHAR2(50);   -- GIS_Y
        V10 VARCHAR2(50);   -- USR_NUMERO
        V11 VARCHAR2(20);   -- MED_FECHA_CARGA
        V12 VARCHAR2(50);   -- MMO_CODIGO
        V13 VARCHAR2(50);   -- LEM_CODIGO
        V14 VARCHAR2(50);   -- IDSUMINISTRO
        V15 VARCHAR2(50);   -- IDMEDIDOR

        SQLSTMT VARCHAR2(20000);
                MEDIDORES_FILE UTL_FILE.FILE_TYPE;
                FIRST_ROW BOOLEAN := TRUE;

                BEGIN
                -- Abrir el archivo
                MEDIDORES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'MEDIDORES_NORMALIZADO.CSV', 'R');

                        LOOP
                            BEGIN
                                UTL_FILE.GET_LINE(MEDIDORES_FILE, V1);

                                -- Omitir la primera fila (encabezados)
                                IF FIRST_ROW THEN
                                    FIRST_ROW := FALSE;
                                    CONTINUE;
                                END IF;

                                -- Extraer valores como VARCHAR2
                                V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- MED_NUMERO
                                V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- MED_NUMEROSERIE
                                V4 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 3)) = '0' THEN NULL
                                        ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 3)) END; -- EMP_NUMERO_PROVEEDOR
                                V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4); -- MED_DIGITOS
                                V6 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5); -- EST_CODIGO
                                V7 := TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 6)); 
                                V7 := REPLACE(V7, '.', ','); -- MED_FACTOR_CALIB
                                V8 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)) = '0.00000000000000' OR
                                TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)), '.', ',') END; -- GIS_X
                                V9 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 8)) = '0.00000000000000'
                                OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 8)) = '0.0' THEN NULL
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 8)), '.', ',') END;
                                V10 := REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 9)), '0', '1'); -- USR_NUMERO
                                V11 := CASE WHEN REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) = '/  /       :  :' OR REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) = '30/12/1899' THEN '01/01/1977'  
                                ELSE TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)), 'DD/MM/YYYY HH24:MI:SS') END;  -- MED_FECHA_CARGA
                                V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11); -- MMO_CODIGO
                                V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12); -- LEM_CODIGO
                                V14 := REGEXP_SUBSTR(V1, '[^,]+', 1, 13); -- IDSUMINISTRO
                                V15 := REGEXP_SUBSTR(V1, '[^,]+', 1, 14); -- IDMEDIDOR


                            -- Construir y ejecutar la sentencia SQL
                            SQLSTMT := 'INSERT INTO MEDIDORES (MED_NUMERO, MED_NUMEROSERIE, EMP_NUMERO_PROVEEDOR, MED_DIGITOS, 
                                        EST_CODIGO, MED_FACTOR_CALIB, GIS_X, GIS_Y, USR_NUMERO, MED_FECHA_CARGA, 
                                        MMO_CODIGO, LEM_CODIGO, IDSUMINISTRO, IDMEDIDOR) 
                                                VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12, :13, :14)';
                            
                            EXECUTE IMMEDIATE SQLSTMT 
                            USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15;

        EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l?nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V7);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(MEDIDORES_FILE);
        END;
        
    /* CARGA DE LECTURAS_SUMINISTROS */

        DECLARE
        V1  VARCHAR2(20000); -- L?nea completa del CSV
        V2  VARCHAR2(50);   -- LES_CODIGO
        V3  VARCHAR2(50);   -- LES_FECHA_ALTA
        V4  VARCHAR2(50);   -- FES_FECHA_ANTERIOR
        V5  VARCHAR2(10);   -- LES_PERIODO
        V6  VARCHAR2(50);   -- SUM_NUMERO
        V7  VARCHAR2(50);   -- MED_NUMERO
        V8  VARCHAR2(50);   -- SRU_NUMERO
        V9  VARCHAR2(50);   -- LEM_CODIGO
        V10 VARCHAR2(50);   -- EST_CODIGO
        V11 VARCHAR2(20);   -- CBP_NUMERO
        V12 VARCHAR2(50);   -- CBT_NUMERO
        V13 VARCHAR2(50);   -- SCP_NUMERO

        SQLSTMT VARCHAR2(20000);
                LEC_SUMINISTROS UTL_FILE.FILE_TYPE;
                FIRST_ROW BOOLEAN := TRUE;

                BEGIN
                -- Abrir el archivo
                LEC_SUMINISTROS := UTL_FILE.FOPEN('MIG_CEEZ', 'LECTURAS_SUMINISTROS.CSV', 'R');

                        LOOP
                            BEGIN
                                UTL_FILE.GET_LINE(LEC_SUMINISTROS, V1);

                                -- Omitir la primera fila (encabezados)
                                IF FIRST_ROW THEN
                                    FIRST_ROW := FALSE;
                                    CONTINUE;
                                END IF;

                                -- Extraer valores como VARCHAR2
                                V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- LEC_CODIGO
                                V3 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 2)), 'DD/MM/YYYY');  -- LES_FECHA_ALTA
                                V4 := TO_DATE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 3)), 'DD/MM/YYYY');  -- LES_FECHA_ANTERIOR
                                V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4); -- LES_PERIODO
                                V6 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5); -- SUM_NUMERO
                                V7 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6); -- MED_NUMERO
                                V8 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)) = '0' THEN NULL
                                ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 7)) END; -- SRU_NUMERO
                                V9 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8); -- LEM_CODIGO
                                V10 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9); -- EST_CODIGO
                                V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 10)) = '0' THEN NULL
                                ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 10)) END; -- CBP_NUMERO
                                V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11); -- CBP_NUMERO
                                V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12); -- SCP_NUMERO


                            -- Construir y ejecutar la sentencia SQL
                            SQLSTMT := 'INSERT INTO LECTURAS_SUMINISTROS (LES_CODIGO, LES_FECHA_ALTA, LES_FECHA_ANTERIOR, LES_PERIODO, 
                                        SUM_NUMERO, MED_NUMERO, SRU_NUMERO, LEM_CODIGO, EST_CODIGO, CBP_NUMERO, 
                                        CBT_NUMERO, SCP_NUMERO) 
                                                VALUES (:1, :2, :3, :4, :5, :6, :7, :8, :9, :10, :11, :12)';
                            
                            EXECUTE IMMEDIATE SQLSTMT 
                            USING V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13;

        EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l?nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V1);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(LEC_SUMINISTROS);
        END;
        
    /* CARGA DE LECTURAS_SUMINISTROS_ITEMS */

        DECLARE
        V1  VARCHAR2(20000); -- L?nea completa del CSV
        V2  VARCHAR2(50);   -- LES_CODIGO
        V3  VARCHAR2(50);   -- LEC_CODIGO
        V4  VARCHAR2(50);   -- LSI_DESCRIPCION
        V5  VARCHAR2(10);   -- LSI_LECTURA_ANTERIOR
        V6  VARCHAR2(50);   -- LSI_LECTURA_ACTUAL
        V7  VARCHAR2(50);   -- LSI_CANTIDAD_UNIDADES

        SQLSTMT VARCHAR2(20000);
                LEC_ITEMS UTL_FILE.FILE_TYPE;
                FIRST_ROW BOOLEAN := TRUE;

                BEGIN
                -- Abrir el archivo
                LEC_ITEMS := UTL_FILE.FOPEN('MIG_CEEZ', 'LECTURAS_SUMINISTROS_ITEMS.CSV', 'R');

                        LOOP
                            BEGIN
                                UTL_FILE.GET_LINE(LEC_ITEMS, V1);

                                -- Omitir la primera fila (encabezados)
                                IF FIRST_ROW THEN
                                    FIRST_ROW := FALSE;
                                    CONTINUE;
                                END IF;

                                -- Extraer valores como VARCHAR2
                                V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- LES_CODIGO
                                V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- LEC_CODIGO
                                V4 := REGEXP_SUBSTR(V1, '[^,]+', 1, 3); -- LES_DESCRIPCION
                                V5 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)) = '0.0' THEN '0,0'
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)), '.', ',') END; -- LSI_LECTURA_ANTERIOR
                                V6 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)) = '0.0' THEN '0,0'
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)), '.', ',') END; -- LSI_LECTURA_ACTUAL
                                V7 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 6)) = '0.0' THEN '0,0'
                                ELSE REPLACE(TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 6)), '.', ',') END; -- LSI_CANTIDAD_UNIDADES


                            -- Construir y ejecutar la sentencia SQL
                            SQLSTMT := 'INSERT INTO LECTURAS_SUMINISTROS_ITEMS (
                                        LES_CODIGO, LEC_CODIGO, LSI_DESCRIPCION,
                                        LSI_LECTURA_ANTERIOR, LSI_LECTURA_ACTUAL, LSI_CANTIDAD_UNIDADES
                                    ) VALUES (:1, :2, :3, :4, :5, :6)';

                            EXECUTE IMMEDIATE SQLSTMT 
                            USING V2, V3, V4, V5, V6, V7;

        EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        EXIT;
                    WHEN OTHERS THEN 
                        DBMS_OUTPUT.PUT_LINE('Error en la l?nea: ' || V1 || ' Error: ' || SQLERRM);
                        DBMS_OUTPUT.PUT_LINE('V1: ' || V7);
                END;
            END LOOP;

            -- Cerrar el archivo
            UTL_FILE.FCLOSE(LEC_ITEMS);
        END;
    

        BEGIN
    -- Abrir el archivo
    DOMICILIOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'DOMICILIOS_NORMALIZADO.CSV', 'R');

    LOOP
        BEGIN
            UTL_FILE.GET_LINE(DOMICILIOS_FILE, V1);

            -- Omitir la primera fila (encabezados)
            IF FIRST_ROW THEN
                FIRST_ROW := FALSE;
                CONTINUE;
            END IF;

            -- Extracción de columnas
            V2  := REGEXP_SUBSTR(V1, '[^,]+', 1, 1);  -- DOM_CODIGO
            V3  := REGEXP_SUBSTR(V1, '[^,]+', 1, 2);  -- LOC_NUMERO
            V4  := REGEXP_SUBSTR(V1, '[^,]+', 1, 3);  -- CAL_NUMERO
            V5  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)) = '0' THEN NULL
                       ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)) END;  -- CAL_NUMERO_DESDE
            V6  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)) = '0' THEN NULL
                       ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)) END;  -- CAL_NUMERO_HASTA
            V7  := REGEXP_SUBSTR(V1, '[^,]+', 1, 6);  -- DOM_NUMERO
            V8  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)) = '-' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7) END;  -- DOM_BLOQUE
            V9  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8)) = '999' 
            OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8) END;  -- DOM_PISO
            V10 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) = '999'
            OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9) END;  -- DOM_DEPARTAMENTO
            V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '999'
            OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) END;  -- DOM_PARCELA
            V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11);  -- CPL_NUMERO
            V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12);  -- DOM_LOTE
            V14 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13) END;  -- DOM_GIS_X
            V15 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14) END;  -- DOM_GIS_Y
            V16 := REGEXP_SUBSTR(V1, '[^,]+', 1, 15);  -- BAR_NUMERO
            V17 := REGEXP_SUBSTR(V1, '[^,]+', 1, 16);  -- DOM_SECCION
            V18 := REGEXP_SUBSTR(V1, '[^,]+', 1, 17);  -- DOM_MANZANA
            V19 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '999'
            OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '0' THEN NULL
                       ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18) END;  -- DOM_SUBPARCELA

            -- Insertar en la tabla
            SQLSTMT := 'INSERT INTO DOMICILIOS (
                            DOM_CODIGO, LOC_NUMERO, CAL_NUMERO, CAL_NUMERO_DESDE,
                            CAL_NUMERO_HASTA, DOM_NUMERO, DOM_BLOQUE, DOM_PISO,
                            DOM_DEPARTAMENTO, DOM_PARCELA, CPL_NUMERO, DOM_LOTE,
                            DOM_GIS_X, DOM_GIS_Y, BAR_NUMERO, DOM_SECCION,
                            DOM_MANZANA, DOM_SUBPARCELA
                        ) VALUES (
                            :1, :2, :3, :4, :5, :6, :7, :8, :9,
                            :10, :11, :12, :13, :14, :15, :16, :17, :18
                        )';

            EXECUTE IMMEDIATE SQLSTMT
                USING V2, V3, V4, V5, V6, V7, V8, V9, V10,
                      V11, V12, V13, V14, V15, V16, V17, V18, V19;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT;
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Error en la línea: ' || V1);
                DBMS_OUTPUT.PUT_LINE('Mensaje: ' || SQLERRM);
        END;
    END LOOP;

    -- Cerrar archivo
    UTL_FILE.FCLOSE(DOMICILIOS_FILE);
    END;
    /

    /* CARGA DE DOMICILIOS */
    DECLARE
        -- Línea completa del CSV
        V1  VARCHAR2(20000);

        -- Variables para cada columna
        V2  VARCHAR2(100);   -- DOM_CODIGO
        V3  VARCHAR2(100);   -- LOC_NUMERO
        V4  VARCHAR2(100);   -- CAL_NUMERO
        V5  VARCHAR2(100);   -- CAL_NUMERO_DESDE
        V6  VARCHAR2(100);   -- CAL_NUMERO_HASTA
        V7  VARCHAR2(100);   -- DOM_NUMERO
        V8  VARCHAR2(100);   -- DOM_BLOQUE
        V9  VARCHAR2(100);   -- DOM_PISO
        V10 VARCHAR2(100);   -- DOM_DEPARTAMENTO
        V11 VARCHAR2(100);   -- DOM_PARCELA
        V12 VARCHAR2(100);   -- CPL_NUMERO
        V13 VARCHAR2(100);   -- DOM_LOTE
        V14 VARCHAR2(100);   -- DOM_GIS_X
        V15 VARCHAR2(100);   -- DOM_GIS_Y
        V16 VARCHAR2(100);   -- BAR_NUMERO
        V17 VARCHAR2(100);   -- DOM_SECCION
        V18 VARCHAR2(100);   -- DOM_MANZANA
        V19 VARCHAR2(100);   -- DOM_SUBPARCELA

        SQLSTMT         VARCHAR2(20000);
        DOMICILIOS_FILE UTL_FILE.FILE_TYPE;
        FIRST_ROW       BOOLEAN := TRUE;
    BEGIN
        -- Abrir el archivo
        DOMICILIOS_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'DOMICILIOS.CSV', 'R');

        LOOP
            BEGIN
                UTL_FILE.GET_LINE(DOMICILIOS_FILE, V1);

                -- Omitir la primera fila (encabezados)
                IF FIRST_ROW THEN
                    FIRST_ROW := FALSE;
                    CONTINUE;
                END IF;

                -- Extracción de columnas
                V2  := REGEXP_SUBSTR(V1, '[^,]+', 1, 1);  -- DOM_CODIGO
                V3  := REGEXP_SUBSTR(V1, '[^,]+', 1, 2);  -- LOC_NUMERO
                V4  := REGEXP_SUBSTR(V1, '[^,]+', 1, 3);  -- CAL_NUMERO
                V5  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)) = '0' THEN NULL
                        ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 4)) END;  -- CAL_NUMERO_DESDE
                V6  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)) = '0' THEN NULL
                        ELSE TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '[^,]+', 1, 5)) END;  -- CAL_NUMERO_HASTA
                V7  := REGEXP_SUBSTR(V1, '[^,]+', 1, 6);  -- DOM_NUMERO
                V8  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7)) = '-' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 7) END;  -- DOM_BLOQUE
                V9  := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8)) = '999' 
                OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 8) END;  -- DOM_PISO
                V10 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) = '999'
                OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 9) END;  -- DOM_DEPARTAMENTO
                V11 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '999'
                OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 10) END;  -- DOM_PARCELA
                V12 := REGEXP_SUBSTR(V1, '[^,]+', 1, 11);  -- CPL_NUMERO
                V13 := REGEXP_SUBSTR(V1, '[^,]+', 1, 12);  -- DOM_LOTE
                V14 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 13) END;  -- DOM_GIS_X
                V15 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 14) END;  -- DOM_GIS_Y
                V16 := REGEXP_SUBSTR(V1, '[^,]+', 1, 15);  -- BAR_NUMERO
                V17 := REGEXP_SUBSTR(V1, '[^,]+', 1, 16);  -- DOM_SECCION
                V18 := REGEXP_SUBSTR(V1, '[^,]+', 1, 17);  -- DOM_MANZANA
                V19 := CASE WHEN TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '999'
                OR TRIM(BOTH '"' FROM REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18)) = '0' THEN NULL
                        ELSE REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 18) END;  -- DOM_SUBPARCELA

                -- Insertar en la tabla
                SQLSTMT := 'INSERT INTO DOMICILIOS (
                                DOM_CODIGO, LOC_NUMERO, CAL_NUMERO, CAL_NUMERO_DESDE,
                                CAL_NUMERO_HASTA, DOM_NUMERO, DOM_BLOQUE, DOM_PISO,
                                DOM_DEPARTAMENTO, DOM_PARCELA, CPL_NUMERO, DOM_LOTE,
                                DOM_GIS_X, DOM_GIS_Y, BAR_NUMERO, DOM_SECCION,
                                DOM_MANZANA, DOM_SUBPARCELA
                            ) VALUES (
                                :1, :2, :3, :4, :5, :6, :7, :8, :9,
                                :10, :11, :12, :13, :14, :15, :16, :17, :18
                            )';

                EXECUTE IMMEDIATE SQLSTMT
                    USING V2, V3, V4, V5, V6, V7, V8, V9, V10,
                        V11, V12, V13, V14, V15, V16, V17, V18, V19;

            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                    EXIT;
                WHEN OTHERS THEN
                    DBMS_OUTPUT.PUT_LINE('Error en la línea: ' || V1);
                    DBMS_OUTPUT.PUT_LINE('Mensaje: ' || SQLERRM);
            END;
        END LOOP;

        -- Cerrar archivo
        UTL_FILE.FCLOSE(DOMICILIOS_FILE);
    END;
    /


    /* CARGA DE DOMICILIOS_ENTIDADES */

        DECLARE
        V1  VARCHAR2(20000); -- L?nea completa del CSV
        V2  VARCHAR2(50);   -- DEN_NUMERO
        V3  VARCHAR2(50);   -- TDO_CODIGO
        V4  VARCHAR2(50);   -- DEN_CODIGO_REGISTRO
        V5  VARCHAR2(10);   -- TAB_CODIGO
        V6  VARCHAR2(50);   -- DOM_CODIGO
        V7  VARCHAR2(50);   -- DEN_DEFECTO

        SQLSTMT VARCHAR2(20000);
                DOMICILIOS_ENTIDADES_FILE UTL_FILE.FILE_TYPE;
                FIRST_ROW BOOLEAN := TRUE;

                BEGIN
                -- Abrir el archivo
                DOMICILIOS_ENTIDADES_FILE := UTL_FILE.FOPEN('MIG_CEEZ', 'DOMICILIOS_ENTIDADES.CSV', 'R');

                        LOOP
                            BEGIN
                                UTL_FILE.GET_LINE(DOMICILIOS_ENTIDADES_FILE, V1);

                                -- Omitir la primera fila (encabezados)
                                IF FIRST_ROW THEN
                                    FIRST_ROW := FALSE;
                                    CONTINUE;
                                END IF;

                                -- Extraer valores como VARCHAR2
                                V2 := REGEXP_SUBSTR(V1, '[^,]+', 1, 1); -- DEN_NUMERO
                                V3 := REGEXP_SUBSTR(V1, '[^,]+', 1, 2); -- TDO_CODIGO
                                V4 := REGEXP_SUBSTR(V1, '[^,]+', 1, 3); -- DEN_CODIGO_REGISTRO
                                V5 := REGEXP_SUBSTR(V1, '[^,]+', 1, 4); -- TAB_CODIGO
                                V6 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 5); -- DOM_CODIGO
                                V7 := REGEXP_SUBSTR(V1, '([^,"]+|"[^"]*")', 1, 6); -- DEN_DEFECTO


                            -- Construir y ejecutar la sentencia SQL
                            SQLSTMT := 'INSERT INTO DOMICILIOS_ENTIDADES (DEN_NUMERO, TDO_CODIGO, DEN_CODIGO_REGISTRO, TAB_CODIGO, 
                                        DOM_CODIGO, DEN_DEFECTO) 
                                                VALUES (:1, :2, :3, :4, :5, :6)';
                            
                            EXECUTE IMMEDIATE SQLSTMT 
                            USING V2, V3, V4, V5, V6, V7;

    
END;
