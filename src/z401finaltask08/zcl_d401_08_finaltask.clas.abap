CLASS zcl_d401_08_finaltask DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d401_08_finaltask IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

***************** Fill Data
    DATA(lo_rental) = NEW lcl_rental( ).

    lcl_demo_data=>fill_rental( io_rental = lo_rental ).

    lo_rental->display_vehicles( io_out = out ).


***************** Max kapazität
    DATA(lo_max_truck) = lo_rental->get_max_cargo( ).

    IF lo_max_truck IS BOUND.
      out->write( `Lkw mit der höchsten Frachtkapazität:................` ).
      lo_max_truck->display_attributes( io_out = out ).
    ENDIF.




  ENDMETHOD.

ENDCLASS.
