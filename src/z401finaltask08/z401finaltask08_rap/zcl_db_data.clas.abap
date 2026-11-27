CLASS zcl_db_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .


  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_db_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    lcl_db_data=>fill( io_out = out ).
  ENDMETHOD.
ENDCLASS.
