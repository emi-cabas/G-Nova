BEGIN
    /* DOMICILIOS_ENTIDADES */

    DELETE FROM DOMICILIOS_ENTIDADES WHERE DEN_NUMERO != 646;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE DEN_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_dennro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(DEN_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_dennro
        FROM DOMICILIOS_ENTIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE DEN_NUMERO
                           START WITH ' || v_max_number_dennro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* DOMICILIOS */
    
    DELETE FROM DOMICILIOS WHERE DOM_CODIGO != 646;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE DOM_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_domcod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(DOM_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_domcod
        FROM DOMICILIOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE DOM_CODIGO
                           START WITH ' || v_max_number_domcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* TELEFONOS */  
    DELETE FROM TELEFONOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEL_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_telcod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(TEL_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_telcod
        FROM TELEFONOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEL_CODIGO
                           START WITH ' || v_max_number_telcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SUMINISTROS_MEDIDORES */
    
    DELETE FROM SUMINISTROS_MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SME_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_smenro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SME_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_smenro
        FROM SUMINISTROS_MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE SME_NUMERO
                           START WITH ' || v_max_number_smenro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* MEDIDORES */
    DELETE FROM MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE MED_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_mednro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(MED_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_mednro
        FROM MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE MED_NUMERO
                           START WITH ' || v_max_number_mednro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SUMINISTROS */ 
    DELETE FROM SUMINISTROS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SUM_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'DECLARE
                          v_max_number_sumnro NUMBER;
                      BEGIN
                          SELECT NVL(MAX(SUM_NUMERO), 0) + 1 INTO v_max_number_sumnro FROM SUMINISTROS;
                          EXECUTE IMMEDIATE ''CREATE SEQUENCE SUM_NUMERO
                                             START WITH '' || v_max_number_sumnro || ''
                                             MAXVALUE 999999999
                                             MINVALUE 1
                                             NOCYCLE
                                             NOCACHE
                                             NOORDER'';
                      END;'; 

    /* ACCIONISTAS */
    DELETE FROM ACCIONISTAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE ACC_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_accnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(ACC_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_accnro
        FROM ACCIONISTAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE ACC_NUMERO
                           START WITH ' || v_max_number_accnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    
END;