*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_db_data DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS fill
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.
ENDCLASS.

CLASS lcl_db_data IMPLEMENTATION.
  METHOD fill.
    SELECT SINGLE vehicle_uuid
      FROM zd401_08_vehicle
      INTO @DATA(lv_existing).

    IF sy-subrc = 0.
      io_out->write( `Tabelle enthält bereits Fahrzeuge.` ).
      RETURN.
    ENDIF.

    DATA lt_vehicles TYPE STANDARD TABLE OF zd401_08_vehicle
                     WITH EMPTY KEY.

    lt_vehicles = VALUE #(
      ( vehicle_type = 'T' make = 'Mercedes'
        model = 'Actros' price = 150 cargo = 18 )
      ( vehicle_type = 'T' make = 'MAN'
        model = 'TGX' price = 140 cargo = 15 )
      ( vehicle_type = 'T' make = 'Volvo'
        model = 'FH' price = 160 cargo = 25 )
      ( vehicle_type = 'T' make = 'Mercedes'
        model = 'Sprinter' price = 80 cargo = '1.5' )
      ( vehicle_type = 'T' make = 'Iveco'
        model = 'Daily' price = 75 cargo = 1 )
      ( vehicle_type = 'B' make = 'Mercedes'
        model = 'Citaro' price = 200 seats = 40 )
      ( vehicle_type = 'B' make = 'MAN'
        model = 'Lion Coach' price = 250 seats = 50 )
      ( vehicle_type = 'B' make = 'Setra'
        model = 'S 515 HD' price = 280 seats = 49 )
      ( vehicle_type = 'B' make = 'Volvo'
        model = '9700' price = 260 seats = 55 )
      ( vehicle_type = 'B' make = 'Neoplan'
        model = 'Skyliner' price = 320 seats = 80 )
    ).

    GET TIME STAMP FIELD DATA(lv_timestamp).
    DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    TRY.
        LOOP AT lt_vehicles ASSIGNING FIELD-SYMBOL(<vehicle>).
          <vehicle>-vehicle_uuid =
            cl_system_uuid=>create_uuid_x16_static( ).
          <vehicle>-currency_code = 'EUR'.
          <vehicle>-color = 'Weiß'.
          <vehicle>-created_by = lv_user.
          <vehicle>-created_at = lv_timestamp.
          <vehicle>-last_changed_by = lv_user.
          <vehicle>-last_changed_at = lv_timestamp.
          <vehicle>-local_last_changed_at = lv_timestamp.
        ENDLOOP.

        INSERT zd401_08_vehicle FROM TABLE @lt_vehicles.
        COMMIT WORK.
        io_out->write( `10 Fahrzeuge gespeichert.` ).

      CATCH cx_uuid_error INTO DATA(lx_uuid).
        io_out->write( lx_uuid->get_text( ) ).

      CATCH cx_sy_open_sql_db INTO DATA(lx_sql).
        ROLLBACK WORK.
        io_out->write( lx_sql->get_text( ) ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
