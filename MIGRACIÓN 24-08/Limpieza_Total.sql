BEGIN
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
    
    /* COMPROBANTES_ITEMS */
    DELETE FROM COMPROBANTES_ITEMS WHERE 1=1;
        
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
    
    /* DETALLES_AUDITORIA */
    DELETE FROM CEEZ_DB.DETALLES_AUDITORIA WHERE 1=1;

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
    
       /* CDT_CONCEPTOS_CATEGORIAS */
    DELETE FROM CEEZ_DB.CDT_CONCEPTOS_CATEGORIAS CCA
    WHERE CCA.CPT_NUMERO IN (SELECT CPT.CPT_NUMERO FROM CONCEPTOS CPT WHERE CPT.TIC_CODIGO NOT IN (3, 4, 5, 6, 9, 10, 11, 16, 17, 18, 19));
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CCA_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_ccacod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CCA_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_ccacod
        FROM CEEZ_DB.CDT_CONCEPTOS_CATEGORIAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CCA_CODIGO
                           START WITH ' || v_max_number_ccacod || '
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
                      
    /* CFS_VENCIMIENTOS */ 
    /* Tiene CFS_NUMERO (Restricci�n CFV_CFS_FK), necesaria para limpiar la tabla siguiente, que a su vez 
    se necesita para limpiar SERVICIOS_RUTAS */
    DELETE FROM CEEZ_DB.CFS_VENCIMIENTOS WHERE 1=1;
    
    /* COMPROBANTES_PROCESOS */ 
    /* Para no limpiar completamente esta tabla porque tiene varias restricciones se hace un UPDATE de CFS_NUMERO */
    UPDATE CEEZ_DB.COMPROBANTES_PROCESOS SET CFS_NUMERO = NULL WHERE 1=1;
    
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
    
        /* GRUPOS_CONCEPTOS_CALC_ITEMS */
    DELETE FROM CEEZ_DB.GRUPOS_CONCEPTOS_CALC_ITEMS GCCA
    WHERE GCCA.CPT_NUMERO IN (SELECT CPT.CPT_NUMERO FROM CONCEPTOS CPT WHERE CPT.TIC_CODIGO NOT IN (3, 4, 5, 6, 9, 10, 11, 16, 17, 18, 19));

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.GCI_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'DECLARE
                          v_max_number_gcinro NUMBER;
                      BEGIN
                          SELECT NVL(MAX(GCI_NUMERO), 0) + 1 INTO v_max_number_gcinro FROM CEEZ_DB.GRUPOS_CONCEPTOS_CALC_ITEMS;
                          EXECUTE IMMEDIATE ''CREATE SEQUENCE CEEZ_DB.GCI_NUMERO
                                             START WITH '' || v_max_number_gcinro || ''
                                             MAXVALUE 999999999
                                             MINVALUE 1
                                             NOCYCLE
                                             NOCACHE
                                             NOORDER'';
                      END;';


    /* CONCEPTOS_CUADROS_TARIFARIOS */
    DELETE FROM CEEZ_DB.CONCEPTOS_CUADROS_TARIFARIOS CCT
    WHERE CCT.CPT_NUMERO IN (SELECT CPT.CPT_NUMERO FROM CONCEPTOS CPT WHERE CPT.TIC_CODIGO NOT IN (3, 4, 5, 6, 9, 10, 11, 16, 17, 18, 19));

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CCT_CODIGO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    DECLARE
        v_max_number_cctcod NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CCT_CODIGO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cctcod
        FROM CEEZ_DB.CONCEPTOS_CUADROS_TARIFARIOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CCT_CODIGO
                           START WITH ' || v_max_number_cctcod || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    /* SUMINISTROS_CONCEPTOS */
    DELETE FROM CEEZ_DB.SUMINISTROS_CONCEPTOS SMC
    WHERE SMC.CPT_NUMERO IN (SELECT CPT.CPT_NUMERO FROM CONCEPTOS CPT WHERE CPT.TIC_CODIGO NOT IN (3, 4, 5, 6, 9, 10, 11, 16, 17, 18, 19));
    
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
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE 'DECLARE
                          v_max_number_sumnro NUMBER;
                      BEGIN
                          SELECT NVL(MAX(SUM_NUMERO), 0) + 1 INTO v_max_number_sumnro FROM CEEZ_DB.SUMINISTROS;
                          EXECUTE IMMEDIATE ''CREATE SEQUENCE CEEZ_DB.SUM_NUMERO
                                             START WITH '' || v_max_number_sumnro || ''
                                             MAXVALUE 999999999
                                             MINVALUE 1
                                             NOCYCLE
                                             NOCACHE
                                             NOORDER'';
                      END;';    
                      
    /* SERVICIOS_CATEGORIAS */
    DELETE FROM CEEZ_DB.SERVICIOS_CATEGORIAS WHERE SCA_NUMERO != 1;
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.SCA_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_scanro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(SCA_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_scanro
        FROM CEEZ_DB.SERVICIOS_CATEGORIAS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.SCA_NUMERO
                           START WITH ' || v_max_number_scanro || '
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
                      
    /* TIPOS_CONEXIONES_SERVICIOS */

    DELETE FROM CEEZ_DB.TIPOS_CONEXIONES_SERVICIOS WHERE 1=1;                         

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

    /* CONCEPTOS */
    DELETE FROM CEEZ_DB.CONCEPTOS 
    WHERE CPT_NUMERO NOT IN (
    SELECT CPT_NUMERO 
    FROM CONCEPTOS
    WHERE TO_CHAR(CPT_NUMERO) IN (SELECT PAC_VALOR FROM PARAMETROS_COMPROBANTES)
    OR TIC_CODIGO IN (3, 4, 5, 6, 9, 10, 11, 16, 17, 18, 19)
    OR TO_CHAR(CPT_NUMERO) IN (SELECT PAG_VALOR FROM PARAMETROS_GENERALES));
    
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE CEEZ_DB.CPT_NUMERO';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    
    DECLARE
        v_max_number_cptnro NUMBER;
    BEGIN
        
        SELECT LPAD(NVL(MAX(TO_NUMBER(SUBSTR(CPT_NUMERO, -9))), 0) + 1, 9, '0')
        INTO v_max_number_cptnro
        FROM CEEZ_DB.CONCEPTOS;
        
        EXECUTE IMMEDIATE 'CREATE SEQUENCE CEEZ_DB.CPT_NUMERO
                           START WITH ' || v_max_number_cptnro || '
                           MAXVALUE 999999999
                           MINVALUE 1
                           NOCYCLE
                           NOCACHE
                           NOORDER';
    END;

    DELETE FROM CONCEPTOS WHERE CPT_NUMERO >= 2 AND CPT_NUMERO <= 140; -- CONCEPTOS PROVENIENTES DE LA CEEZ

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