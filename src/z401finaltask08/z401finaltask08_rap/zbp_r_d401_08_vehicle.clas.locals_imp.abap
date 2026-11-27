CLASS lhc_zr_d401_08_vehicle DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR ZrD40108Vehicle
        RESULT result,
      checkCargo FOR VALIDATE ON SAVE
       keys FOR ZrD40108Vehicle~checkCargo.
ENDCLASS.

CLASS lhc_zr_d401_08_vehicle IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD checkCargo.

    READ ENTITIES OF zr_d401_08_vehicle IN LOCAL MODE
      ENTITY ZrD40108Vehicle
      FIELDS ( VehicleType Cargo )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_vehicles).

    LOOP AT lt_vehicles INTO DATA(ls_vehicle).

      IF ls_vehicle-VehicleType = 'T'
         AND ls_vehicle-Cargo < 2.

        APPEND VALUE #(
          %tky = ls_vehicle-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-warning
            text = 'Dieser Lkw transportiert weniger als zwei Tonnen.' )
          %element-Cargo = if_abap_behv=>mk-on
        ) TO reported-ZrD40108Vehicle.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
