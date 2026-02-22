BEGIN
    /* H_SUMINISTROS */
    DELETE FROM TEST_DB.H_SUMINISTROS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.HSU_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_hsunro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(HSU_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_hsunro
        FROM TEST_DB.H_SUMINISTROS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.HSU_NUMERO
                           START WITH ' || v_max_number_hsunro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    /* DOMICILIOS_ENTIDADES */

    DELETE FROM TEST_DB.DOMICILIOS_ENTIDADES WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.DEN_NUMERO';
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
        FROM TEST_DB.DOMICILIOS_ENTIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.DEN_NUMERO
                           START WITH ' || v_max_number_dennro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* DOMICILIOS */

    DELETE FROM TEST_DB.DOMICILIOS WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.DOM_CODIGO';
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
        FROM TEST_DB.DOMICILIOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.DOM_CODIGO
                           START WITH ' || v_max_number_domcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* LECTURAS_SUMINISTROS_ITEMS */
    
    DELETE FROM TEST_DB.LECTURAS_SUMINISTROS_ITEMS WHERE 1=1;
    /* LECTURAS_SUMINISTROS */
    
    DELETE FROM TEST_DB.LECTURAS_SUMINISTROS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.LES_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_lescod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(LES_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_lescod
        FROM TEST_DB.LECTURAS_SUMINISTROS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.LES_CODIGO
                           START WITH ' || v_max_number_lescod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SUMINISTROS_MEDIDORES */
    DELETE FROM TEST_DB.SUMINISTROS_MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.SME_NUMERO';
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
        FROM TEST_DB.SUMINISTROS_MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.SME_NUMERO
                           START WITH ' || v_max_number_smenro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* MEDIDORES */
    DELETE FROM TEST_DB.MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.MED_NUMERO';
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
        FROM TEST_DB.MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.MED_NUMERO
                           START WITH ' || v_max_number_mednro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* COMPROBANTES_ITEMS_IMPUESTOS */
    DELETE FROM TEST_DB.COMPROBANTES_ITEMS_IMPUESTOS WHERE 1=1;
    /* COMPROBANTES_ITEMS */
    DELETE FROM TEST_DB.COMPROBANTES_ITEMS WHERE 1=1;
    
    /* COMPROBANTES_VENCIMIENTOS */
    DELETE FROM TEST_DB.COMPROBANTES_VENCIMIENTOS WHERE 1=1;
    
    /* COMPROBANTES_RELACIONADOS */
    DELETE FROM TEST_DB.COMPROBANTES_RELACIONADOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CBR_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cbrnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CBR_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cbrnro
        FROM TEST_DB.COMPROBANTES_RELACIONADOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CBR_NUMERO
                           START WITH ' || v_max_number_cbrnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
     
    /* COMPROBANTES_APLICACIONES */
    DELETE FROM TEST_DB.COMPROBANTES_APLICACIONES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CMA_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_companro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CMA_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_companro
        FROM TEST_DB.COMPROBANTES_APLICACIONES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CMA_NUMERO
                           START WITH ' || v_max_number_companro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* COMPROBANTES_FORMAS_PAGOS */
    DELETE FROM TEST_DB.COMPROBANTES_FORMAS_PAGOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CFP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cfpnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CFP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cfpnro
        FROM TEST_DB.COMPROBANTES_FORMAS_PAGOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CFP_NUMERO
                           START WITH ' || v_max_number_cfpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CAJAS_MOVIMIENTOS */
    DELETE FROM TEST_DB.CAJAS_MOVIMIENTOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CAM_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_camnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CAM_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_camnro
        FROM TEST_DB.CAJAS_MOVIMIENTOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CAM_NUMERO
                           START WITH ' || v_max_number_camnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CPT_LISTAS_PRECIOS_ITEMS */
    DELETE FROM TEST_DB.CPT_LISTAS_PRECIOS_ITEMS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CLP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_clpnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CLP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_clpnro
        FROM TEST_DB.CPT_LISTAS_PRECIOS_ITEMS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CLP_NUMERO
                           START WITH ' || v_max_number_clpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CPT_PRECIOS_REPOSICION */
    DELETE FROM TEST_DB.CPT_PRECIOS_REPOSICION WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CPR_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cptrep NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CPR_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cptrep
        FROM TEST_DB.CPT_PRECIOS_REPOSICION;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CPR_NUMERO
                           START WITH ' || v_max_number_cptrep || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SERVICIOS_ACCIONES_ITEMS_CBTS */
    DELETE FROM TEST_DB.SERVICIOS_ACCIONES_ITEMS_CBTS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.SAI_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_sainrocbt NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SAI_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_sainrocbt
        FROM TEST_DB.SERVICIOS_ACCIONES_ITEMS_CBTS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.SAI_NUMERO
                           START WITH ' || v_max_number_sainrocbt || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
       
    /* COMPROBANTES */
    DELETE FROM TEST_DB.COMPROBANTES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.CBT_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cbtnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CBT_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cbtnro
        FROM TEST_DB.COMPROBANTES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.CBT_NUMERO
                           START WITH ' || v_max_number_cbtnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SUMINISTROS_CONCEPTOS */
    DELETE FROM TEST_DB.SUMINISTROS_CONCEPTOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.SMC_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_smccod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SMC_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_smccod
        FROM TEST_DB.SUMINISTROS_CONCEPTOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.SMC_CODIGO
                           START WITH ' || v_max_number_smccod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SERVICIOS_ACCIONES_ITEMS */
    DELETE FROM TEST_DB.SERVICIOS_ACCIONES_ITEMS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.SAI_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_sainroemp NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SAI_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_sainroemp
        FROM TEST_DB.SERVICIOS_ACCIONES_ITEMS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.SAI_NUMERO
                           START WITH ' || v_max_number_sainroemp || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
        /* SUMINISTROS */ 
    
    DELETE FROM TEST_DB.SUMINISTROS WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.SUM_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            -- Error ORA-02289: sequence does not exist
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_sumnro NUMBER;
    BEGIN
        SELECT NVL(MAX(SUM_NUMERO), 0) + 1 INTO v_max_number_sumnro FROM TEST_DB.SUMINISTROS;
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.SUM_NUMERO
                           START WITH ' || v_max_number_sumnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* FAMILIARES */
    DELETE FROM TEST_DB.FAMILIARES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.FAM_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_famnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(FAM_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_famnro
        FROM TEST_DB.FAMILIARES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.FAM_NUMERO
                           START WITH ' || v_max_number_famnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* ACCIONISTAS */
    DELETE FROM TEST_DB.ACCIONISTAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.ACC_NUMERO';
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
        FROM TEST_DB.ACCIONISTAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.ACC_NUMERO
                           START WITH ' || v_max_number_accnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* ENTIDADES_COBRANZA_EXTERNA */
    DELETE FROM TEST_DB.ENTIDADES_COBRANZA_EXTERNA WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE TEST_DB.ECE_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_ecenro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(ECE_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_ecenro
        FROM TEST_DB.ENTIDADES_COBRANZA_EXTERNA;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE TEST_DB.ECE_NUMERO
                           START WITH ' || v_max_number_ecenro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
END;