BEGIN
    /* LECTURAS_SUMINISTROS_ITEMS */
    
    DELETE FROM CEEZ_DB.LECTURAS_SUMINISTROS_ITEMS WHERE 1=1;
    /* LECTURAS_SUMINISTROS */
    
    DELETE FROM CEEZ_DB.LECTURAS_SUMINISTROS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.LES_CODIGO';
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
        FROM CEEZ_DB.LECTURAS_SUMINISTROS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.LES_CODIGO
                           START WITH ' || v_max_number_lescod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* STOCK_DISPOSITIVOS */
    
    DELETE FROM CEEZ_DB.STOCK_DISPOSITIVOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.STD_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_stdnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(STD_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_stdnro
        FROM CEEZ_DB.STOCK_DISPOSITIVOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.STD_NUMERO
                           START WITH ' || v_max_number_stdnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* H_SUMINISTROS */
    DELETE FROM CEEZ_DB.H_SUMINISTROS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.HSU_NUMERO';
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
        FROM CEEZ_DB.H_SUMINISTROS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.HSU_NUMERO
                           START WITH ' || v_max_number_hsunro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SUMINISTROS_MEDIDORES */
    DELETE FROM CEEZ_DB.SUMINISTROS_MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SME_NUMERO';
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
        FROM CEEZ_DB.SUMINISTROS_MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SME_NUMERO
                           START WITH ' || v_max_number_smenro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* MEDIDORES */
    DELETE FROM CEEZ_DB.MEDIDORES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.MED_NUMERO';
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
        FROM CEEZ_DB.MEDIDORES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.MED_NUMERO
                           START WITH ' || v_max_number_mednro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* COMPROBANTES_ITEMS_IMPUESTOS */
    DELETE FROM CEEZ_DB.COMPROBANTES_ITEMS_IMPUESTOS WHERE 1=1;
    /* COMPROBANTES_ITEMS */
    DELETE FROM CEEZ_DB.COMPROBANTES_ITEMS WHERE 1=1;
    
    /* COMPROBANTES_VENCIMIENTOS */
    DELETE FROM CEEZ_DB.COMPROBANTES_VENCIMIENTOS WHERE 1=1;
    
    /* COMPROBANTES_RELACIONADOS */
    DELETE FROM CEEZ_DB.COMPROBANTES_RELACIONADOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CBR_NUMERO';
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
        FROM CEEZ_DB.COMPROBANTES_RELACIONADOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CBR_NUMERO
                           START WITH ' || v_max_number_cbrnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
     
    /* COMPROBANTES_APLICACIONES */
    DELETE FROM CEEZ_DB.COMPROBANTES_APLICACIONES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CMA_NUMERO';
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
        FROM CEEZ_DB.COMPROBANTES_APLICACIONES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CMA_NUMERO
                           START WITH ' || v_max_number_companro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* COMPROBANTES_FORMAS_PAGOS */
    DELETE FROM CEEZ_DB.COMPROBANTES_FORMAS_PAGOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CFP_NUMERO';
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
        FROM CEEZ_DB.COMPROBANTES_FORMAS_PAGOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CFP_NUMERO
                           START WITH ' || v_max_number_cfpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CAJAS_MOVIMIENTOS */
    DELETE FROM CEEZ_DB.CAJAS_MOVIMIENTOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CAM_NUMERO';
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
        FROM CEEZ_DB.CAJAS_MOVIMIENTOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CAM_NUMERO
                           START WITH ' || v_max_number_camnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CPT_LISTAS_PRECIOS_ITEMS */
    DELETE FROM CEEZ_DB.CPT_LISTAS_PRECIOS_ITEMS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CLP_NUMERO';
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
        FROM CEEZ_DB.CPT_LISTAS_PRECIOS_ITEMS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CLP_NUMERO
                           START WITH ' || v_max_number_clpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CPT_PRECIOS_REPOSICION */
    DELETE FROM CEEZ_DB.CPT_PRECIOS_REPOSICION WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CPR_NUMERO';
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
        FROM CEEZ_DB.CPT_PRECIOS_REPOSICION;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CPR_NUMERO
                           START WITH ' || v_max_number_cptrep || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SERVICIOS_ACCIONES_ITEMS_CBTS */
    DELETE FROM CEEZ_DB.SERVICIOS_ACCIONES_ITEMS_CBTS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SAI_NUMERO';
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
        FROM CEEZ_DB.SERVICIOS_ACCIONES_ITEMS_CBTS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SAI_NUMERO
                           START WITH ' || v_max_number_sainrocbt || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
       
    /* COMPROBANTES */
    DELETE FROM CEEZ_DB.COMPROBANTES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CBT_NUMERO';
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
        FROM CEEZ_DB.COMPROBANTES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CBT_NUMERO
                           START WITH ' || v_max_number_cbtnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* EMPRESAS_ACTIVIDADES */
    DELETE FROM CEEZ_DB.EMPRESAS_ACTIVIDADES WHERE 1=1;

    /* EMPRESAS_JURISDICCIONES */
    DELETE FROM CEEZ_DB.EMPRESAS_JURISDICCIONES WHERE EMP_NUMERO != 1;
    
    /* Ac� tambi�n el per�odo es s�lo anual */

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.EJU_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_ejunro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(EJU_NUMERO, -6))), 0) + 1, 6, '0')
        INTO v_max_number_ejunro
        FROM CEEZ_DB.EMPRESAS_JURISDICCIONES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.EJU_NUMERO
                           START WITH ' || v_max_number_ejunro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* CONCEPTOS_EMPRESAS */
    DELETE FROM CEEZ_DB.CONCEPTOS_EMPRESAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CEM_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cemnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CEM_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cemnro
        FROM CEEZ_DB.CONCEPTOS_EMPRESAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CEM_NUMERO
                           START WITH ' || v_max_number_cemnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* EMPRESAS */
    -- No borrar la empresa propia, que es la EMP_NUMERO = 1.
    DELETE FROM CEEZ_DB.EMPRESAS WHERE EMP_NUMERO != 1 OR EMP_PROPIA != 'S';
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.EMP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.EMP_NUMERO
                   START WITH 2
                   MAXVALUE 999999999
                   MINVALUE 1
                   NOCYCLE
                   NOCACHE
                   NOORDER';
    
     /* ACCIONISTAS */
    DELETE FROM CEEZ_DB.ACCIONISTAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.ACC_NUMERO';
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
        FROM CEEZ_DB.ACCIONISTAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.ACC_NUMERO
                           START WITH ' || v_max_number_accnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* DISTRITOS */                   
    DELETE FROM CEEZ_DB.DISTRITOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.DIS_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_disnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(DIS_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_disnro
        FROM CEEZ_DB.DISTRITOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.DIS_NUMERO
                           START WITH ' || v_max_number_disnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* SERVICIOS_ACCIONES_ITEMS */
    DELETE FROM CEEZ_DB.SERVICIOS_ACCIONES_ITEMS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SAI_NUMERO';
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
        FROM CEEZ_DB.SERVICIOS_ACCIONES_ITEMS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SAI_NUMERO
                           START WITH ' || v_max_number_sainroemp || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* EMPRESAS */
    -- No borrar la empresa propia, que es la EMP_NUMERO = 1.
    DELETE FROM CEEZ_DB.EMPRESAS WHERE EMP_NUMERO != 1 OR EMP_PROPIA != 'S';
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.EMP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.EMP_NUMERO
                   START WITH 2
                   MAXVALUE 999999999
                   MINVALUE 1
                   NOCYCLE
                   NOCACHE
                   NOORDER';

    
    /* DETALLES_AUDITORIA */
    DELETE FROM CEEZ_DB.DETALLES_AUDITORIA WHERE 1=1;
    
    /* AUDITORIA */
    DELETE FROM CEEZ_DB.AUDITORIA WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.AUD_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_audnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(AUD_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_audnro
        FROM CEEZ_DB.AUDITORIA;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.AUD_NUMERO
                           START WITH ' || v_max_number_audnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* RETENCIONES_CPTOS_ACTIVIDADES */
    DELETE FROM CEEZ_DB.RETENCIONES_CPTOS_ACTIVIDADES WHERE 1=1;
    /* ACTIVIDADES */
    DELETE FROM CEEZ_DB.ACTIVIDADES WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.ACT_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.ACT_NUMERO
                        START WITH 1
                        MAXVALUE 999999999
                        MINVALUE 1
                        NOCYCLE
                        NOCACHE
                        NOORDER';
     /* MARCAS */                   
    DELETE FROM CEEZ_DB.MARCAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.MAR_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_marnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(MAR_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_marnro
        FROM CEEZ_DB.MARCAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.MAR_NUMERO
                           START WITH ' || v_max_number_marnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* MEDIDORES_MODELOS */
    DELETE FROM CEEZ_DB.MEDIDORES_MODELOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.MMO_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_mmocod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(MMO_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_mmocod
        FROM CEEZ_DB.MEDIDORES_MODELOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.MMO_CODIGO
                           START WITH ' || v_max_number_mmocod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* DOMICILIOS_ENTIDADES */

    DELETE FROM CEEZ_DB.DOMICILIOS_ENTIDADES WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.DEN_NUMERO';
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
        FROM CEEZ_DB.DOMICILIOS_ENTIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.DEN_NUMERO
                           START WITH ' || v_max_number_dennro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* DOMICILIOS */

    DELETE FROM CEEZ_DB.DOMICILIOS WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.DOM_CODIGO';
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
        FROM CEEZ_DB.DOMICILIOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.DOM_CODIGO
                           START WITH ' || v_max_number_domcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* CODIGOS_POSTALES_LOCALIDADES */

    DELETE FROM CEEZ_DB.CODIGOS_POSTALES_LOCALIDADES LOC WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CPL_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_cplnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CPL_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cplnro
        FROM CEEZ_DB.CODIGOS_POSTALES_LOCALIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CPL_NUMERO
                           START WITH ' || v_max_number_cplnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* CALLES_LOCALIDADES */
    DELETE FROM CEEZ_DB.CALLES_LOCALIDADES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CAL_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_calnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CAL_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_calnro
        FROM CEEZ_DB.CALLES_LOCALIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CAL_NUMERO
                           START WITH ' || v_max_number_calnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* BARRIOS_LOCALIDADES */
    DELETE FROM CEEZ_DB.BARRIOS_LOCALIDADES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.BAR_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_barnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(BAR_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_barnro
        FROM CEEZ_DB.BARRIOS_LOCALIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.BAR_NUMERO
                           START WITH ' || v_max_number_barnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* CAJAS */
    DELETE FROM CEEZ_DB.CAJAS WHERE USR_NUMERO != 1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CAJ_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_funcod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CAJ_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_funcod
        FROM CEEZ_DB.CAJAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CAJ_NUMERO
                           START WITH ' || v_max_number_funcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;


    /* PERSONAS */
    DELETE FROM CEEZ_DB.PERSONAS WHERE LOC_NUMERO_NACIMIENTO != 2126;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.PRS_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_barnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(PRS_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_barnro
        FROM CEEZ_DB.PERSONAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.PRS_NUMERO
                           START WITH ' || v_max_number_barnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;
    
    /* LOCALIDADES */

    DELETE FROM CEEZ_DB.LOCALIDADES LOC
    WHERE LOC.LOC_NUMERO NOT IN (1563, 2126);

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.LOC_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_locnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(LOC_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_locnro
        FROM CEEZ_DB.LOCALIDADES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.LOC_NUMERO
                           START WITH ' || v_max_number_locnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;


    /* PERCEPCIONES_REGLAMENTACIONES */
    DELETE FROM CEEZ_DB.PERCEPCIONES_REGLAMENTACIONES WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.REP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_pernro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(REP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_pernro
        FROM CEEZ_DB.PERCEPCIONES_REGLAMENTACIONES WHERE 1=1;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.REP_NUMERO
                           START WITH ' || v_max_number_pernro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* PROVINCIAS */

    DELETE FROM PROVINCIAS WHERE PRV_CODIGO != 'NQ';

    /* SUMINISTROS_CONCEPTOS */
    DELETE FROM CEEZ_DB.SUMINISTROS_CONCEPTOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SMC_CODIGO';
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
        FROM CEEZ_DB.SUMINISTROS_CONCEPTOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SMC_CODIGO
                           START WITH ' || v_max_number_smccod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SUMINISTROS_UDF */ -- Es necesario limpiar esta tabla por la restriccion "SUMINISTROS_SUD_PK"
    DELETE FROM CEEZ_DB.SUMINISTROS_UDF WHERE 1=1;

    /* SUMINISTROS_DISPOSITIVOS */ -- Es necesario limpiar esta tabla por la restriccion "SUM_DSP_FK"
    DELETE FROM CEEZ_DB.SUMINISTROS_DISPOSITIVOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SDP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_sdpnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SDP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_sdpnro
        FROM CEEZ_DB.SUMINISTROS_DISPOSITIVOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SDP_NUMERO
                           START WITH ' || v_max_number_sdpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SUMINISTROS */ 
    
    DELETE FROM CEEZ_DB.SUMINISTROS WHERE 1=1;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SUM_NUMERO';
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
        SELECT NVL(MAX(SUM_NUMERO), 0) + 1 INTO v_max_number_sumnro FROM CEEZ_DB.SUMINISTROS;
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SUM_NUMERO
                           START WITH ' || v_max_number_sumnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SERVICIOS_CIRCUITOS_POSTALES */
    DELETE FROM CEEZ_DB.SERVICIOS_CIRCUITOS_POSTALES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SCP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_scpnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SCP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_scpnro
        FROM CEEZ_DB.SERVICIOS_CIRCUITOS_POSTALES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SCP_NUMERO
                           START WITH ' || v_max_number_scpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* COMPROBANTES_PROCESOS */
    DELETE FROM CEEZ_DB.COMPROBANTES_PROCESOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CBP_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;
    
    DECLARE
        v_max_number_cbpnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CBP_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cbpnro
        FROM CEEZ_DB.COMPROBANTES_PROCESOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CBP_NUMERO
                           START WITH ' || v_max_number_cbpnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* CFS_VENCIMIENTOS */ 
    /* Tiene CFS_NUMERO (Restricci�n CFV_CFS_FK), necesaria para limpiar la tabla siguiente, que a su vez 
    se necesita para limpiar SERVICIOS_RUTAS */
    DELETE FROM CEEZ_DB.CFS_VENCIMIENTOS WHERE 1=1;

    
    /* CALENDARIO_FACT_SERVICIOS */ 
    DELETE FROM CEEZ_DB.CALENDARIOS_FACT_SERVICIOS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CFS_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_cfsnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CFS_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cfsnro
        FROM CEEZ_DB.CALENDARIOS_FACT_SERVICIOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CFS_NUMERO
                           START WITH ' || v_max_number_cfsnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;  

    /* SERVICIOS_RUTAS */                   
    DELETE FROM CEEZ_DB.SERVICIOS_RUTAS WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SRU_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_srunro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SRU_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_srunro
        FROM CEEZ_DB.SERVICIOS_RUTAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SRU_NUMERO
                           START WITH ' || v_max_number_srunro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* FAMILIARES */
    DELETE FROM CEEZ_DB.FAMILIARES WHERE 1=1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.FAM_NUMERO';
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
        FROM CEEZ_DB.FAMILIARES;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.FAM_NUMERO
                           START WITH ' || v_max_number_famnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;




END;