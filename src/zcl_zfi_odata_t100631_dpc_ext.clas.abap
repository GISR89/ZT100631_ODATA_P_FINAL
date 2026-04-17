CLASS zcl_zfi_odata_t100631_dpc_ext DEFINITION
  PUBLIC
  INHERITING FROM zcl_zfi_odata_t100631_dpc
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS /iwbep/if_mgw_appl_srv_runtime~get_expanded_entityset REDEFINITION.

  PROTECTED SECTION.

    METHODS: zbkpf_lgset_create_entity REDEFINITION,
      zbkpf_lgset_get_entity    REDEFINITION,
      zbkpf_lgset_get_entityset REDEFINITION,
      zbkpf_lgset_update_entity REDEFINITION,
      zbkpf_lgset_delete_entity REDEFINITION,

      zbseg_lgset_create_entity REDEFINITION,
      zbseg_lgset_get_entity    REDEFINITION,
      zbseg_lgset_get_entityset REDEFINITION,
      zbseg_lgset_update_entity REDEFINITION,
      zbseg_lgset_delete_entity REDEFINITION.

  PRIVATE SECTION.

ENDCLASS.

CLASS zcl_zfi_odata_t100631_dpc_ext IMPLEMENTATION.

  METHOD zbkpf_lgset_create_entity.

    DATA ls_zbkpf_lg TYPE zbkpf_lg.

    io_data_provider->read_entry_data( IMPORTING es_data = ls_zbkpf_lg ).

    INSERT zbkpf_lg FROM ls_zbkpf_lg.

    IF sy-subrc EQ 0.
      er_entity = ls_zbkpf_lg.
    ELSE.

      DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                            msgno = '002'
                                            attr1 = 'INSERT error').

      RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
        EXPORTING
          textid = ls_message.
    ENDIF.

  ENDMETHOD.

  METHOD zbseg_lgset_create_entity.

    DATA ls_zbseg_lg TYPE zbseg_lg.

    io_data_provider->read_entry_data( IMPORTING es_data = ls_zbseg_lg ).

    INSERT zbseg_lg FROM ls_zbseg_lg.

    IF sy-subrc EQ 0.
      er_entity = ls_zbseg_lg.
    ELSE.

      DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                            msgno = '002'
                                            attr1 = 'INSERT error').

      RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
        EXPORTING
          textid = ls_message.
    ENDIF.

  ENDMETHOD.

  METHOD zbkpf_lgset_get_entity.

    DATA(lo_facade) = me->/iwbep/if_mgw_conv_srv_runtime~get_dp_facade( ).

    DATA(lt_client_header) = lo_facade->get_request_header( ).

    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.

    SELECT SINGLE FROM zbkpf_lg
       FIELDS *
       WHERE  bukrs EQ @lv_bukrs
          AND belnr EQ @lv_belnr
          AND gjahr EQ @lv_gjahr
       INTO @er_entity.

  ENDMETHOD.

  METHOD zbseg_lgset_get_entity.

    DATA(lo_facade) = me->/iwbep/if_mgw_conv_srv_runtime~get_dp_facade( ).

    DATA(lt_client_header) = lo_facade->get_request_header( ).

    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.
    DATA(lv_buzei) = it_key_tab[ name = 'Buzei' ]-value.

    SELECT SINGLE FROM zbseg_lg
       FIELDS *
       WHERE  bukrs EQ @lv_bukrs
          AND belnr EQ @lv_belnr
          AND gjahr EQ @lv_gjahr
          AND buzei EQ @lv_buzei
       INTO @er_entity.

  ENDMETHOD.

  METHOD zbkpf_lgset_get_entityset.

    SELECT FROM zbkpf_lg
         FIELDS *
         INTO TABLE @et_entityset.

  ENDMETHOD.

  METHOD zbseg_lgset_get_entityset.

    SELECT FROM zbseg_lg
         FIELDS *
         INTO TABLE @et_entityset.

  ENDMETHOD.

  METHOD zbkpf_lgset_update_entity.

    DATA ls_zbkpf_lg_odata TYPE zbkpf_lg.
    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.

    SELECT SINGLE FROM zbkpf_lg
           FIELDS *
           WHERE  bukrs EQ @lv_bukrs
              AND belnr EQ @lv_belnr
              AND gjahr EQ @lv_gjahr
           INTO @DATA(ls_zbkpf_lg_ddbb).

    IF sy-subrc EQ 0.

      io_data_provider->read_entry_data( IMPORTING es_data = ls_zbkpf_lg_odata ).

      DATA(ls_zbkpf_lg_update) = VALUE zbkpf_lg( bukrs       = lv_bukrs
                                                 belnr       = lv_belnr
                                                 gjahr       = lv_gjahr
                                                 blart       = COND #( WHEN ls_zbkpf_lg_odata-blart IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-blart
                                                                       ELSE ls_zbkpf_lg_ddbb-blart )
                                                 bldat       = COND #( WHEN ls_zbkpf_lg_odata-bldat IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-bldat
                                                                       ELSE ls_zbkpf_lg_ddbb-bldat )
                                                 budat       = COND #( WHEN ls_zbkpf_lg_odata-budat IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-budat
                                                                       ELSE ls_zbkpf_lg_ddbb-budat )
                                                 monat       = COND #( WHEN ls_zbkpf_lg_odata-monat IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-monat
                                                                       ELSE ls_zbkpf_lg_ddbb-monat )
                                                 cpudt       = COND #( WHEN ls_zbkpf_lg_odata-cpudt IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-cpudt
                                                                       ELSE ls_zbkpf_lg_ddbb-cpudt )
                                                 cputm       = COND #( WHEN ls_zbkpf_lg_odata-cputm IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-cputm
                                                                       ELSE ls_zbkpf_lg_ddbb-cputm )
                                                 aedat       = COND #( WHEN ls_zbkpf_lg_odata-aedat IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-aedat
                                                                       ELSE ls_zbkpf_lg_ddbb-aedat )
                                                 upddt       = COND #( WHEN ls_zbkpf_lg_odata-upddt IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-upddt
                                                                       ELSE ls_zbkpf_lg_ddbb-upddt )
                                                 wwert       = COND #( WHEN ls_zbkpf_lg_odata-wwert IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-wwert
                                                                       ELSE ls_zbkpf_lg_ddbb-wwert )
                                                 usnam       = COND #( WHEN ls_zbkpf_lg_odata-usnam IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-usnam
                                                                       ELSE ls_zbkpf_lg_ddbb-usnam )
                                                 tcode       = COND #( WHEN ls_zbkpf_lg_odata-tcode IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-tcode
                                                                       ELSE ls_zbkpf_lg_ddbb-tcode )
                                                 bvorg       = COND #( WHEN ls_zbkpf_lg_odata-bvorg IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-bvorg
                                                                       ELSE ls_zbkpf_lg_ddbb-bvorg )
                                                 xblnr       = COND #( WHEN ls_zbkpf_lg_odata-xblnr IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-xblnr
                                                                       ELSE ls_zbkpf_lg_ddbb-xblnr )
                                                 dbblg       = COND #( WHEN ls_zbkpf_lg_odata-dbblg IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-dbblg
                                                                       ELSE ls_zbkpf_lg_ddbb-dbblg )
                                                 dbblg_gjahr = COND #( WHEN ls_zbkpf_lg_odata-dbblg_gjahr IS NOT INITIAL
                                                                       THEN ls_zbkpf_lg_odata-dbblg_gjahr
                                                                       ELSE ls_zbkpf_lg_ddbb-dbblg_gjahr )    ).

      UPDATE zbkpf_lg FROM ls_zbkpf_lg_update.

      IF sy-subrc EQ 0.
        er_entity = ls_zbkpf_lg_odata.
      ELSE.
        DATA(lv_exception) = abap_true.
      ENDIF.

    ELSE.
      lv_exception = abap_true.
    ENDIF.

    IF lv_exception EQ abap_true.

      DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                                  msgno = '002'
                                                  attr1 = 'UPDATE error').

      RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
        EXPORTING
          textid = ls_message.
    ENDIF.

  ENDMETHOD.

  METHOD zbseg_lgset_update_entity.

    DATA ls_zbseg_lg_odata TYPE zbseg_lg.

    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.
    DATA(lv_buzei) = it_key_tab[ name = 'Buzei' ]-value.

    SELECT SINGLE FROM zbseg_lg
           FIELDS *
           WHERE  bukrs EQ @lv_bukrs
              AND belnr EQ @lv_belnr
              AND gjahr EQ @lv_gjahr
              AND buzei EQ @lv_buzei
           INTO @DATA(ls_zbseg_lg_ddbb).

    IF sy-subrc EQ 0.

      io_data_provider->read_entry_data( IMPORTING es_data = ls_zbseg_lg_odata ).

      DATA(ls_zbseg_lg_update) = VALUE zbseg_lg( bukrs       = lv_bukrs
                                                 belnr       = lv_belnr
                                                 gjahr       = lv_gjahr
                                                 buzei       = lv_buzei
                                                 buzid       = COND #( WHEN ls_zbseg_lg_odata-buzid IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-buzid
                                                                       ELSE ls_zbseg_lg_ddbb-buzid )
                                                 augdt       = COND #( WHEN ls_zbseg_lg_odata-augdt IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-augdt
                                                                       ELSE ls_zbseg_lg_ddbb-augdt )
                                                 augcp       = COND #( WHEN ls_zbseg_lg_odata-augcp IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-augcp
                                                                       ELSE ls_zbseg_lg_ddbb-augcp )
                                                 augbl       = COND #( WHEN ls_zbseg_lg_odata-augbl IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-augbl
                                                                       ELSE ls_zbseg_lg_ddbb-augbl )
                                                 bschl       = COND #( WHEN ls_zbseg_lg_odata-bschl IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-bschl
                                                                       ELSE ls_zbseg_lg_ddbb-bschl )
                                                 koart       = COND #( WHEN ls_zbseg_lg_odata-koart IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-koart
                                                                       ELSE ls_zbseg_lg_ddbb-koart )
                                                 umskz       = COND #( WHEN ls_zbseg_lg_odata-umskz IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-umskz
                                                                       ELSE ls_zbseg_lg_ddbb-umskz )
                                                 umsks       = COND #( WHEN ls_zbseg_lg_odata-umsks IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-umsks
                                                                       ELSE ls_zbseg_lg_ddbb-umsks )
                                                 zumsk       = COND #( WHEN ls_zbseg_lg_odata-zumsk IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-zumsk
                                                                       ELSE ls_zbseg_lg_ddbb-zumsk )
                                                 shkzg       = COND #( WHEN ls_zbseg_lg_odata-shkzg IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-shkzg
                                                                       ELSE ls_zbseg_lg_ddbb-shkzg )
                                                 gsber       = COND #( WHEN ls_zbseg_lg_odata-gsber IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-gsber
                                                                       ELSE ls_zbseg_lg_ddbb-gsber )
                                                 pargb       = COND #( WHEN ls_zbseg_lg_odata-pargb IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-pargb
                                                                       ELSE ls_zbseg_lg_ddbb-pargb )
                                                 tax_country = COND #( WHEN ls_zbseg_lg_odata-tax_country IS NOT INITIAL
                                                                       THEN ls_zbseg_lg_odata-tax_country
                                                                       ELSE ls_zbseg_lg_ddbb-tax_country ) ).

      UPDATE zbseg_lg FROM ls_zbseg_lg_update.

      IF sy-subrc EQ 0.
        er_entity = ls_zbseg_lg_odata.
      ELSE.
        DATA(lv_exception) = abap_true.
      ENDIF.

    ELSE.
      lv_exception = abap_true.
    ENDIF.

    IF lv_exception EQ abap_true.

      DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                                  msgno = '002'
                                                  attr1 = 'UPDATE error').

      RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
        EXPORTING
          textid = ls_message.
    ENDIF.

  ENDMETHOD.

  METHOD zbkpf_lgset_delete_entity.

    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.

    DELETE FROM zbkpf_lg WHERE bukrs EQ @lv_bukrs
                           AND belnr EQ @lv_belnr
                           AND gjahr EQ @lv_gjahr.

    CHECK sy-subrc NE 0.

    DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                                      msgno = '002'
                                                      attr1 = 'DELETE error').

    RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
      EXPORTING
        textid = ls_message.

  ENDMETHOD.

  METHOD zbseg_lgset_delete_entity.

    DATA(lv_bukrs) = it_key_tab[ name = 'Bukrs' ]-value.
    DATA(lv_belnr) = it_key_tab[ name = 'Belnr' ]-value.
    DATA(lv_gjahr) = it_key_tab[ name = 'Gjahr' ]-value.
    DATA(lv_buzei) = it_key_tab[ name = 'Buzei' ]-value.

    DELETE FROM zbseg_lg WHERE bukrs EQ @lv_bukrs
                           AND belnr EQ @lv_belnr
                           AND gjahr EQ @lv_gjahr
                           AND buzei EQ @lv_buzei.

    CHECK sy-subrc NE 0.

    DATA(ls_message) = VALUE scx_t100key( msgid = 'SY'
                                                      msgno = '002'
                                                      attr1 = 'DELETE error').

    RAISE EXCEPTION TYPE /iwbep/cx_mgw_busi_exception
      EXPORTING
        textid = ls_message.

  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_expanded_entityset.

    CASE iv_entity_set_name.

      WHEN 'ZBKPF_LGSet'.

        SELECT FROM zbkpf_lg
          FIELDS *
          INTO TABLE @DATA(lt_zbkpf_lg).

        IF sy-subrc EQ 0.

          me->copy_data_to_ref( EXPORTING is_data = lt_zbkpf_lg
                                CHANGING  cr_data = er_entityset ).

        ENDIF.

      WHEN 'ZBSEG_LGSet'.

        DATA(lv_bukrs) = it_key_tab[ name = 'bukrs' ]-value.
        DATA(lv_belnr) = it_key_tab[ name = 'belnr' ]-value.
        DATA(lv_gjahr) = it_key_tab[ name = 'gjahr' ]-value.


        SELECT FROM zbseg_lg
          FIELDS *
          WHERE bukrs EQ @lv_bukrs
              AND belnr EQ @lv_belnr
              AND gjahr EQ @lv_gjahr
          INTO TABLE @DATA(lt_zbseg_lg).

        IF sy-subrc EQ 0.

          me->copy_data_to_ref( EXPORTING is_data = lt_zbseg_lg
                                CHANGING  cr_data = er_entityset ).

        ENDIF.

    ENDCASE.

  ENDMETHOD.

ENDCLASS.
